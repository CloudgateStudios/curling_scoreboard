import 'dart:async';

import 'package:curling_scoreboard/constants.dart';
import 'package:curling_scoreboard/controllers/controllers.dart';
import 'package:curling_scoreboard/firebase_options_dev.dart' as dev;
import 'package:curling_scoreboard/firebase_options_prod.dart' as prod;
import 'package:curling_scoreboard/l10n/l10n.dart';
import 'package:curling_scoreboard/models/models.dart';
import 'package:curling_scoreboard/services/bonspiel_service.dart';
import 'package:curling_scoreboard/services/club_clock_service.dart';
import 'package:curling_scoreboard/services/device_status_service.dart';
import 'package:curling_scoreboard/services/league_service.dart';
import 'package:curling_scoreboard/services/registration_service.dart';
import 'package:curling_scoreboard/services/rock_colors_service.dart';
import 'package:curling_scoreboard/services/sync_service.dart';
import 'package:curling_scoreboard/services/update_service.dart';
import 'package:curling_scoreboard/widgets/game_start/league_matchup_picker.dart';
import 'package:curling_scoreboard/widgets/widgets.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _firebaseEnv = String.fromEnvironment(
  'FIREBASE_ENV',
  defaultValue: 'dev',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: _firebaseEnv == 'prod'
        ? prod.DefaultFirebaseOptions.currentPlatform
        : dev.DefaultFirebaseOptions.currentPlatform,
  );
  final prefs = await SharedPreferences.getInstance();
  final registrationService = RegistrationService(prefs);
  runApp(
    CurlingScoreboardApp(
      registrationService: registrationService,
      rockColorsService: RockColorsService(prefs, registrationService)..start(),
      clubClockService: ClubClockService(prefs, registrationService)..start(),
      leagueService: LeagueService(prefs, registrationService)..start(),
      bonspielService: BonspielService(prefs, registrationService)..start(),
      updateService: UpdateService.forCurrentPlatform(prefs)?..start(),
    ),
  );
}

class CurlingScoreboardApp extends StatelessWidget {
  const CurlingScoreboardApp({
    required this.registrationService,
    this.rockColorsService,
    this.clubClockService,
    this.leagueService,
    this.bonspielService,
    this.updateService,
    super.key,
  });

  final RegistrationService registrationService;
  final RockColorsService? rockColorsService;

  /// The paired club's 12 or 24 hour clock. Without it times are 12 hour.
  final ClubClockService? clubClockService;
  final LeagueService? leagueService;
  final BonspielService? bonspielService;
  final UpdateService? updateService;

  @override
  Widget build(BuildContext context) {
    final clock = clubClockService?.use24HourClock;
    return MaterialApp(
      // Times follow the club's clock rather than the device's, so every
      // scoreboard at the club shows them the same way.
      builder: clock == null
          ? null
          : (context, child) => ValueListenableBuilder<bool>(
              valueListenable: clock,
              builder: (context, use24Hour, _) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(alwaysUse24HourFormat: use24Hour),
                child: child!,
              ),
            ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorSchemeSeed: Constants.primaryThemeColor,
        useMaterial3: true,
      ),
      home: CurlingScoreboardScreen(
        registrationService: registrationService,
        rockColorsService: rockColorsService,
        clubClockService: clubClockService,
        leagueService: leagueService,
        bonspielService: bonspielService,
        updateService: updateService,
      ),
    );
  }
}

class CurlingScoreboardScreen extends StatefulWidget {
  const CurlingScoreboardScreen({
    required this.registrationService,
    this.rockColorsService,
    this.clubClockService,
    this.leagueService,
    this.bonspielService,
    this.updateService,
    super.key,
  });

  final RegistrationService registrationService;

  /// The paired club's rock colors. Without it the scoreboard is red and
  /// yellow.
  final RockColorsService? rockColorsService;

  /// The paired club's 12 or 24 hour clock, followed again after pairing.
  final ClubClockService? clubClockService;

  /// The paired club's leagues. Without it only open games can be started.
  final LeagueService? leagueService;

  /// The paired club's bonspiels, whose games the setup screen offers on
  /// their dates.
  final BonspielService? bonspielService;
  final UpdateService? updateService;

  @override
  State<CurlingScoreboardScreen> createState() =>
      _CurlingScoreboardScreenState();
}

class _CurlingScoreboardScreenState extends State<CurlingScoreboardScreen> {
  late final GameController _gameController;
  late final DeviceStatusService _deviceStatus;

  CurlingGame get gameObject => _gameController.game;

  RockColors get _gameRockColors =>
      RockColors.ofTeams(gameObject.team1, gameObject.team2);

  /// True while the game start dialog is up, which is the only time a reload
  /// cannot lose a game in progress.
  bool _awaitingGameStart = false;

  Timer? _updateTimer;
  OverlayEntry? _updateBanner;
  final _updateCountdown = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    final syncService = SyncService(widget.registrationService);
    // Nothing is in progress when the app starts, so a game still marked
    // live on the sheet was abandoned by a reload or crash.
    unawaited(syncService.clearLiveGame());
    _gameController = GameController(syncService: syncService)
      ..addListener(_onGameChanged);
    _deviceStatus = DeviceStatusService(
      write: syncService.pushDeviceStatus,
      updateService: widget.updateService,
      lastSyncError: () => syncService.lastError,
    )..start();
    widget.updateService?.updateAvailable.addListener(_scheduleUpdateReload);
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onGlobalPointer);

    // Need a small delay to allow everything to be setup before showing
    // the start dialog.
    Timer.run(showGameStartDialog);
  }

  void _onGameChanged() => setState(() {});

  /// Any touch while a reload is pending starts the quiet period over.
  void _onGlobalPointer(PointerEvent event) {
    if (event is PointerDownEvent && _updateTimer != null) {
      _scheduleUpdateReload();
    }
  }

  /// Arms the reload onto a new build, if one is available and no game is in
  /// progress. Between games is the natural point to pick it up.
  void _scheduleUpdateReload() {
    _cancelUpdateReload();
    final updates = widget.updateService;
    if (!_awaitingGameStart || updates == null || !updates.canReload) return;

    _updateTimer = Timer(Constants.updateQuietPeriod, _startUpdateCountdown);
  }

  void _startUpdateCountdown() {
    _updateCountdown.value = Constants.updateCountdownSeconds;
    _updateBanner = OverlayEntry(
      builder: (context) =>
          UpdateCountdownBanner(secondsLeft: _updateCountdown),
    );
    Overlay.of(context).insert(_updateBanner!);

    _updateTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateCountdown.value--;
      if (_updateCountdown.value > 0) return;
      _cancelUpdateReload();
      widget.updateService?.reloadIfUpdateAvailable();
    });
  }

  void _cancelUpdateReload() {
    _updateTimer?.cancel();
    _updateTimer = null;
    _updateBanner
      ?..remove()
      ..dispose();
    _updateBanner = null;
  }

  Future<void> showGameStartDialog() async {
    _awaitingGameStart = true;
    _scheduleUpdateReload();
    final newGame = await showDialog<CurlingGame>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        // There is no sensible way to cancel out of starting a game: the
        // scoreboard has nothing to show without one. barrierDismissible does
        // not stop the system back button, so block popping outright too.
        final rockColors = widget.rockColorsService;
        final leagues = widget.leagueService;
        final bonspiels = widget.bonspielService;
        // The dialog can sit open for days between games, so it follows the
        // club's colors, leagues and bonspiels. Once a game starts they are
        // fixed.
        return PopScope(
          canPop: false,
          child: ListenableBuilder(
            listenable: Listenable.merge([
              rockColors?.clubColors,
              leagues?.leagues,
              bonspiels?.bonspiels,
            ]),
            builder: (context, _) => GameStartDialog(
              rockColors: rockColors?.clubColors.value,
              leagues: leagues?.leagues.value ?? const [],
              bonspiels: bonspiels?.bonspiels.value ?? const [],
              sheetId: widget.registrationService.sheetId,
              connection: ConnectionStatus(
                registrationService: widget.registrationService,
                onChanged: _onConnectionChanged,
              ),
            ),
          ),
        );
      },
    );
    _awaitingGameStart = false;
    _cancelUpdateReload();

    // The dialog blocks every dismissal route, so this should not happen.
    // Bail out rather than crashing if it somehow does.
    if (newGame == null) {
      return;
    }

    _gameController.startGame(newGame);
  }

  /// The scoreboard connected to a club or disconnected from one, so its
  /// colors, clock and leagues are now some other club's, or the defaults.
  void _onConnectionChanged() {
    // Let the admin portal see a newly paired scoreboard without waiting for
    // a heartbeat. Does nothing once disconnected.
    _deviceStatus.reportNow();
    widget.rockColorsService?.start();
    widget.clubClockService?.start();
    widget.leagueService?.start();
    widget.bonspielService?.start();
  }

  Future<void> enterScore(CurlingEnd curlingEnd) async {
    if (!_gameController.enterScore(curlingEnd)) {
      return;
    }

    if (gameObject.isGameComplete) {
      await finishGame(context);
    }
  }

  Future<void> finishGame(BuildContext context) async {
    _gameController.finishGame();

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return GameEndDialog(gameObject: gameObject);
      },
    ).then((value) async {
      _gameController.resetForNextGame();
      await showGameStartDialog();
    });
  }

  /// Teams are league or bonspiel teams, so they can only be picked when the
  /// club has leagues, or in a bonspiel game.
  bool get _canChangeTeams =>
      _bonspielOfGame() != null ||
      (widget.leagueService?.leagues.value.isNotEmpty ?? false);

  /// The bonspiel the game is a game of, while the scoreboard still has it.
  Bonspiel? _bonspielOfGame() {
    final id = gameObject.bonspiel?.id;
    if (id == null) return null;
    return widget.bonspielService?.bonspiels.value
        .where((b) => b.id == id)
        .firstOrNull;
  }

  /// Picks the game's teams again: the same league's teams for a league
  /// game, or a league and its teams for an open game. The rock colors stay
  /// as they are; the picker decides which team throws which.
  Future<void> _changeTeams() async {
    if (_bonspielOfGame() case final bonspiel?) {
      return await _changeBonspielTeams(bonspiel);
    }
    final leagues = widget.leagueService?.leagues.value ?? const <League>[];
    final gameLeague = gameObject.league;
    final league =
        leagues.where((league) => league.id == gameLeague?.id).firstOrNull ??
        await showLeagueChooser(
          context,
          leagues: leagues,
          now: DateTime.now(),
          sheetId: widget.registrationService.sheetId,
        );
    if (league == null || !mounted) return;

    LeagueTeam? leagueTeamOf(CurlingTeam team) =>
        league.teams.where((t) => t.id == team.teamId).firstOrNull;
    final team1 = leagueTeamOf(gameObject.team1);
    final team2 = leagueTeamOf(gameObject.team2);

    final picked = await showDialog<LeagueMatchup>(
      context: context,
      builder: (_) => LeagueMatchupPicker(
        league: league,
        rockColors: _gameRockColors,
        initial: team1 == null || team2 == null
            ? null
            : LeagueMatchup(league: league, team1: team1, team2: team2),
      ),
    );
    if (picked == null) return;

    _gameController.changeTeams(
      league: GameLeague(id: picked.league.id, name: picked.league.name),
      team1: picked.team1,
      team2: picked.team2,
    );
  }

  /// Picks a bonspiel game's teams again, with those likely to be in it
  /// first: teams turn up for the wrong game, or the bracket was not up to
  /// date when the game started.
  Future<void> _changeBonspielTeams(Bonspiel bonspiel) async {
    final tag = gameObject.bonspiel!;
    final game = bonspiel.gameById(tag.gameId);
    // The game's own teams, and any team that could have turned up in place
    // of one: those not playing elsewhere in the draw.
    final likely = game == null
        ? bonspiel.teams
        : {
            ...switch (bonspiel.teamsOf(game)) {
              (final a, final b) => [?a, ?b],
            },
            ...bonspiel.freeTeams(game),
          }.toList();
    final picked = await showDialog<LeagueMatchup>(
      context: context,
      builder: (_) => LeagueMatchupPicker(
        league: League(id: bonspiel.id, name: bonspiel.name, teams: likely),
        moreTeams: [
          for (final team in bonspiel.teams)
            if (!likely.any((t) => t.id == team.id)) team,
        ],
        rockColors: _gameRockColors,
        initialTeam1: bonspiel.teams
            .where((t) => t.id == gameObject.team1.teamId)
            .firstOrNull,
        initialTeam2: bonspiel.teams
            .where((t) => t.id == gameObject.team2.teamId)
            .firstOrNull,
      ),
    );
    if (picked == null) return;

    _gameController.changeTeams(
      bonspiel: tag,
      team1: picked.team1,
      team2: picked.team2,
    );
  }

  Future<void> showFinishGameConfirmationDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) {
        return FinishGameDialog(finishGameAction: finishGame);
      },
    );
  }

  Future<void> showEnterScoreDialog(BuildContext context) async {
    final curlingEnd = await showDialog<CurlingEnd>(
      context: context,
      builder: (context) {
        return ScoreInputDialog(
          defaultTeam: gameObject.whichTeamHasHammer(),
          defaultScore: 0,
          end: gameObject.currentPlayingEnd,
          rockColors: _gameRockColors,
          team1Name: gameObject.team1.name,
          team2Name: gameObject.team2.name,
        );
      },
    );

    // Tapping outside the dialog dismisses it without entering a score.
    if (curlingEnd == null) {
      return;
    }

    // Need to add in the current timer value to the end so we get it at the
    // point of entry on the dialog, not when the dialog came up
    curlingEnd.gameTimeInSeconds = _gameController.totalTimerSeconds;

    await enterScore(curlingEnd);
  }

  Future<void> showEditScoreDialog(int end) async {
    // Only ends that have actually been played can be edited. `ends` holds the
    // completed ends, so anything outside it has no score to edit yet. Empty
    // scoreboard cells also report a sentinel end number of -1.
    if (end < 1 || end > gameObject.ends.length) {
      return;
    }

    final curlingEnd = await showDialog<CurlingEnd>(
      context: context,
      builder: (context) {
        return ScoreInputDialog(
          defaultTeam: gameObject.ends[end - 1].scoringTeam,
          defaultScore: gameObject.ends[end - 1].score,
          end: end,
          rockColors: _gameRockColors,
          team1Name: gameObject.team1.name,
          team2Name: gameObject.team2.name,
          onDelete: () => _gameController.deleteEnd(end),
        );
      },
    );

    // Tapping outside the dialog dismisses it without changing the score.
    if (curlingEnd == null) {
      return;
    }

    _gameController.editScore(
      curlingEnd.endNumber,
      curlingEnd.score,
      curlingEnd.scoringTeam,
    );
  }

  @override
  void dispose() {
    widget.updateService?.updateAvailable.removeListener(_scheduleUpdateReload);
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onGlobalPointer);
    _cancelUpdateReload();
    _updateCountdown.dispose();
    _deviceStatus.dispose();
    _gameController
      ..removeListener(_onGameChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 3, bottom: 3),
          child: AppBarActionButton(
            icon: Icons.settings,
            padding: EdgeInsets.zero,
            onPressed: () async {
              await showSettingsDialog(context);
            },
          ),
        ),
        actions: <Widget>[
          // Shows up once the club's leagues load, and goes if they all end;
          // and for a bonspiel game.
          if (widget.leagueService != null || widget.bonspielService != null)
            ListenableBuilder(
              listenable: Listenable.merge([
                widget.leagueService?.leagues,
                widget.bonspielService?.bonspiels,
              ]),
              builder: (context, _) => _canChangeTeams
                  ? AppBarActionButton(
                      icon: Icons.groups,
                      label: context.l10n.appBarTeamsButtonLabel,
                      onPressed: _changeTeams,
                    )
                  : const SizedBox.shrink(),
            ),
          AppBarActionButton(
            icon: Icons.add,
            label: context.l10n.appBarAddScoreButtonLabel,
            onPressed: () async {
              if (gameObject.ends.length < gameObject.numberOfEnds + 1) {
                await showEnterScoreDialog(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.addScoreGameCompleteMessage),
                  ),
                );
              }
            },
          ),
          AppBarActionButton(
            icon: Icons.sports_score,
            label: context.l10n.appBarFinishGameButtonLabel,
            onPressed: () async {
              await showFinishGameConfirmationDialog(context);
            },
          ),
        ],
      ),
      body: buildBody(),
    );
  }

  bool get _hasTeamNames => [
    gameObject.team1,
    gameObject.team2,
  ].any((team) => team.name != team.colorName);

  Widget buildBody() {
    return Column(
      children: [
        Flexible(
          flex: 9,
          child: TotalScoreRow(
            team1Score: gameObject.team1TotalScore,
            team1Color: gameObject.team1.color,
            team1TextColor: gameObject.team1.textColor,
            team1HasHammer: gameObject.team1.hasHammer,
            team1HasLSFE: gameObject.team1.hadLastStoneFirstEnd,
            team2Score: gameObject.team2TotalScore,
            team2Color: gameObject.team2.color,
            team2TextColor: gameObject.team2.textColor,
            team2HasHammer: gameObject.team2.hasHammer,
            team2HasLSFE: gameObject.team2.hadLastStoneFirstEnd,
            endNumber: gameObject.currentPlayingEndForDisplay,
            // Only once a team has a name of its own: otherwise it would
            // just spell out the rock colors.
            team1Name: _hasTeamNames ? gameObject.team1.name : null,
            team2Name: _hasTeamNames ? gameObject.team2.name : null,
            onTeamNamePressed: _canChangeTeams ? _changeTeams : null,
          ),
        ),
        if (gameObject.numberOfPlayersPerTeam > 0)
          Flexible(
            child: GameInfoRowWidget(
              gameTime: Duration(seconds: _gameController.totalTimerSeconds),
              gameTimeOverUnder: Duration(
                seconds: _gameController.overUnderInSeconds,
              ),
            ),
          )
        else
          const SizedBox(height: 0),
        Flexible(
          flex: 4,
          fit: FlexFit.tight,
          child: gameObject.scoreboardStyle == ScoreboardStyle.baseball
              ? ScoreboardBaseballLayout(
                  numberOfEnds: gameObject.numberOfEnds,
                  endsContainerColor: Constants.primaryThemeColor,
                  team1Scores: gameObject.team1ScoresByEnd,
                  team2Scores: gameObject.team2ScoresByEnd,
                  team1FilledColor: gameObject.team1.color,
                  team2FilledColor: gameObject.team2.color,
                  onPressed: showEditScoreDialog,
                )
              : ScoreboardCurlingClubLayout(
                  team1Scores: gameObject.team1ScoresByEnd,
                  team2Scores: gameObject.team2ScoresByEnd,
                  team1Color: gameObject.team1.color,
                  team2Color: gameObject.team2.color,
                  team1TextColor: gameObject.team1.textColor,
                  team2TextColor: gameObject.team2.textColor,
                  scoreRowColor: Constants.primaryThemeColor,
                  scoreRowTextColor: Constants.textHighContrastColor,
                  onPressed: showEditScoreDialog,
                ),
        ),
      ],
    );
  }

  Future<void> showSettingsDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            final l10n = context.l10n;

            return AlertDialog(
              title: Text(l10n.settingsDialogTitle),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsDialogLabelScoreboardStyle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    RadioGroup<ScoreboardStyle>(
                      groupValue: gameObject.scoreboardStyle,
                      onChanged: (value) {
                        setStateDialog(() {
                          _gameController.scoreboardStyle = value!;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<ScoreboardStyle>(
                            title: Text(
                              l10n.settingsDialogScoreboardStyleBaseball,
                            ),
                            value: ScoreboardStyle.baseball,
                          ),
                          RadioListTile<ScoreboardStyle>(
                            title: Text(
                              l10n.settingsDialogScoreboardStyleCurlingClub,
                            ),
                            value: ScoreboardStyle.club,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(l10n.settingsDialogButtonLabelClose),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
