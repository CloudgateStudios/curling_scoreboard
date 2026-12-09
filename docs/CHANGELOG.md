Changelog


## [0.9.1](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.9.0...0.9.1) (2026-12-09)

## [0.9.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.8.2...0.9.0) (2026-11-11)

### Features

* a 12 or 24 hour clock for each club, a sheet filter on Games, and full-width admin pages ([#427](https://github.com/CloudgateStudios/curling_scoreboard/issues/427)) ([e3432b3](https://github.com/CloudgateStudios/curling_scoreboard/commit/e3432b3c9ab8a833a3869ca5e0765b22cf551e83))

## [0.8.2](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.8.1...0.8.2) (2026-11-11)

## [0.8.1](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.8.0...0.8.1) (2026-11-11)

### Features

* a club overview with what is on the ice, what is next and what is left to set up ([#420](https://github.com/CloudgateStudios/curling_scoreboard/issues/420)) ([9f53eb6](https://github.com/CloudgateStudios/curling_scoreboard/commit/9f53eb644bc5a6c6ffa091706a399530638ca5bc))
* a new club wizard with passwords made for you, sheet cards, and a Today view for bonspiels ([#425](https://github.com/CloudgateStudios/curling_scoreboard/issues/425)) ([f26a8fa](https://github.com/CloudgateStudios/curling_scoreboard/commit/f26a8fafa1d81aeade84f5f4b7b2289f2b5f0f74))
* a sidebar for each club, at the same address for every role ([#418](https://github.com/CloudgateStudios/curling_scoreboard/issues/418)) ([9cf844b](https://github.com/CloudgateStudios/curling_scoreboard/commit/9cf844b953f6f58187d1478aa8d155dca318eda2))
* an overview of every club for super admins, a Devices page for each club, and a club switcher ([#424](https://github.com/CloudgateStudios/curling_scoreboard/issues/424)) ([69d43cd](https://github.com/CloudgateStudios/curling_scoreboard/commit/69d43cdc0592cfac38b00a8ae453e0e8955b0a82))
* dark mode for the admin portal, one header on every page, and a save bar for settings ([#426](https://github.com/CloudgateStudios/curling_scoreboard/issues/426)) ([8845c2d](https://github.com/CloudgateStudios/curling_scoreboard/commit/8845c2d53a30b9cf1e817a4a41c51201ab9a9fc4))

## [0.8.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.7.0...0.8.0) (2026-11-07)

### Features

* a linescore for each sheet, to show across a stream between ends ([#400](https://github.com/CloudgateStudios/curling_scoreboard/issues/400)) ([afbf38a](https://github.com/CloudgateStudios/curling_scoreboard/commit/afbf38a3ab5c007638bd071abc65e8e2fa142902))
* clearer service controls for super admins, and a top bar that fits on phones ([#417](https://github.com/CloudgateStudios/curling_scoreboard/issues/417)) ([9fafcf0](https://github.com/CloudgateStudios/curling_scoreboard/commit/9fafcf03961f374fb079a247c7159c60cb69a00d))

## [0.7.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.6.0...0.7.0) (2026-11-07)

### Features

* API answers can be up to 15 seconds old, and a new API key takes up to a minute to work ([#411](https://github.com/CloudgateStudios/curling_scoreboard/issues/411)) ([3fe4278](https://github.com/CloudgateStudios/curling_scoreboard/commit/3fe4278e090464cee2c79da9fa4297e754e7f104))
* scoreboards lock disconnecting for 15 minutes after 5 wrong admin PINs ([#415](https://github.com/CloudgateStudios/curling_scoreboard/issues/415)) ([ef49f53](https://github.com/CloudgateStudios/curling_scoreboard/commit/ef49f53f8cf664bd6bc0ca551602601955aed756))
* super admins can switch off the API, scores pages, display sign-ins and pairing, and club admins their own API ([#412](https://github.com/CloudgateStudios/curling_scoreboard/issues/412)) ([cd1293a](https://github.com/CloudgateStudios/curling_scoreboard/commit/cd1293a38bee3e44512890b14ae1c9c1273a23dc))
* the API, display sign-ins and pairing limit how often each caller may ask ([#413](https://github.com/CloudgateStudios/curling_scoreboard/issues/413)) ([8c7715c](https://github.com/CloudgateStudios/curling_scoreboard/commit/8c7715c676f045c849412c71f3215093490d5e39))

### Bug Fixes

* API answers are never cached by Hosting's CDN, so one caller's answer never reaches another ([#414](https://github.com/CloudgateStudios/curling_scoreboard/issues/414)) ([914e39e](https://github.com/CloudgateStudios/curling_scoreboard/commit/914e39e22bd4b8036bcfcc254e62362ddae2807c))
* name Firestore's resource type in the monitoring filters ([#410](https://github.com/CloudgateStudios/curling_scoreboard/issues/410)) ([a3fec27](https://github.com/CloudgateStudios/curling_scoreboard/commit/a3fec2766cd85f2b24815d0c08307f564967d962))

## [0.6.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.5.0...0.6.0) (2026-11-06)

### Features

* a ceiling on how many instances of each function can run ([#406](https://github.com/CloudgateStudios/curling_scoreboard/issues/406)) ([a15efc0](https://github.com/CloudgateStudios/curling_scoreboard/commit/a15efc0a7b7807ebbb63f702796af5f5b845764d))
* a usage dashboard and alerts for each project ([#407](https://github.com/CloudgateStudios/curling_scoreboard/issues/407)) ([1f89e04](https://github.com/CloudgateStudios/curling_scoreboard/commit/1f89e047b9019c15f621cab4a973e4bf0dca6fe2))
* stream titles from what is on each sheet ([#399](https://github.com/CloudgateStudios/curling_scoreboard/issues/399)) ([c88c23a](https://github.com/CloudgateStudios/curling_scoreboard/commit/c88c23a644b9f5f06d4958d8571e5375642b3e08))

## [0.5.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.4.1...0.5.0) (2026-11-02)

### Features

* the score bug shows its sheet between games, at its full size ([#398](https://github.com/CloudgateStudios/curling_scoreboard/issues/398)) ([d7a855f](https://github.com/CloudgateStudios/curling_scoreboard/commit/d7a855fdd153475aa05b938c779444b4edda1d5b))

## [0.4.1](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.4.0...0.4.1) (2026-10-29)

### Features

* guides for club admins in the portal, under Help ([#393](https://github.com/CloudgateStudios/curling_scoreboard/issues/393)) ([18c0093](https://github.com/CloudgateStudios/curling_scoreboard/commit/18c00937ad97f6ced7ad3fe468f4064304647ac7))
* short league names on the score bug, and long team names that slide ([#392](https://github.com/CloudgateStudios/curling_scoreboard/issues/392)) ([7110815](https://github.com/CloudgateStudios/curling_scoreboard/commit/711081594a0e905373f44acc8a4fdb2395f21d2f))

## [0.4.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.3.0...0.4.0) (2026-10-28)

### Features

* a score bug caption with both the league and the sheet ([#389](https://github.com/CloudgateStudios/curling_scoreboard/issues/389)) ([cf31c86](https://github.com/CloudgateStudios/curling_scoreboard/commit/cf31c8620b9482307555b429a7434481933ef3f8))

## [0.3.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.2.0...0.3.0) (2026-10-28)

### Features

* a public scores page for members to follow games on their phones ([#370](https://github.com/CloudgateStudios/curling_scoreboard/issues/370)) ([268260b](https://github.com/CloudgateStudios/curling_scoreboard/commit/268260bf9731afcf7411428442eafd26f2352e3e))
* choose which side of the score bug the end is on ([#367](https://github.com/CloudgateStudios/curling_scoreboard/issues/367)) ([7f1e2a2](https://github.com/CloudgateStudios/curling_scoreboard/commit/7f1e2a2880da44dc2b1488d131ba111ff78115bf))
* display pages update themselves and report their version to admin ([#368](https://github.com/CloudgateStudios/curling_scoreboard/issues/368)) ([7f4faa1](https://github.com/CloudgateStudios/curling_scoreboard/commit/7f4faa11732106d1274a535bfbeff09ae3480b69))

### Bug Fixes

* the scores page polls once at a time, and only when due ([#371](https://github.com/CloudgateStudios/curling_scoreboard/issues/371)) ([98850a5](https://github.com/CloudgateStudios/curling_scoreboard/commit/98850a54e0dd9286af190bb44e9855e328d5dc45))

## [0.2.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.1.0...0.2.0) (2026-10-27)

### Features

* a larger, easier-to-read score bug with the end beside the scores ([#364](https://github.com/CloudgateStudios/curling_scoreboard/issues/364)) ([08122d7](https://github.com/CloudgateStudios/curling_scoreboard/commit/08122d7f82c43f1a0ff5cf3337986b7b7a1048d4))
* list a league's teams alphabetically in the admin panel ([#366](https://github.com/CloudgateStudios/curling_scoreboard/issues/366)) ([e2851d3](https://github.com/CloudgateStudios/curling_scoreboard/commit/e2851d380b557d2a884e1687415795dfefac5eeb))
* show which rock color the next team picked goes to ([#365](https://github.com/CloudgateStudios/curling_scoreboard/issues/365)) ([0926b21](https://github.com/CloudgateStudios/curling_scoreboard/commit/0926b210e8155207c07dd4760de61e9b8a8ea4b1))

## [0.1.0](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.57...0.1.0) (2026-10-22)

### Features

* play a bonspiel's finals together in its last draw ([#351](https://github.com/CloudgateStudios/curling_scoreboard/issues/351)) ([2f0a8a8](https://github.com/CloudgateStudios/curling_scoreboard/commit/2f0a8a8ef93eba56c031e8c4f4845dd360f8cd7f))
* today's earlier results on the warm room screen ([#353](https://github.com/CloudgateStudios/curling_scoreboard/issues/353)) ([c143474](https://github.com/CloudgateStudios/curling_scoreboard/commit/c14347459d9d3f7841dcd22d29dd1862e88e60ae))

## [0.0.57](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.56...0.0.57) (2026-10-17)

### Features

* a bonspiel screen for the club's TV ([#349](https://github.com/CloudgateStudios/curling_scoreboard/issues/349)) ([bf6de15](https://github.com/CloudgateStudios/curling_scoreboard/commit/bf6de158e0c6ad66b3e48b3a4d998e772474d29c))
* bonspiel pools with standings, in the API and webhook ([#350](https://github.com/CloudgateStudios/curling_scoreboard/issues/350)) ([3e684c7](https://github.com/CloudgateStudios/curling_scoreboard/commit/3e684c768285b9495cbf2aec79ee8423f3a1744a))
* fill in a bonspiel from a knockout template, and see its brackets ([#347](https://github.com/CloudgateStudios/curling_scoreboard/issues/347)) ([9823a72](https://github.com/CloudgateStudios/curling_scoreboard/commit/9823a72a5064d3d38883cfd7efa2a0eee7a4d03a))
* plan bonspiels in the admin portal ([#346](https://github.com/CloudgateStudios/curling_scoreboard/issues/346)) ([df1a6e1](https://github.com/CloudgateStudios/curling_scoreboard/commit/df1a6e1fd7bbc682745a439d3051d277a7b0e912))
* start each sheet's bonspiel game from the scoreboard ([#348](https://github.com/CloudgateStudios/curling_scoreboard/issues/348)) ([10712a5](https://github.com/CloudgateStudios/curling_scoreboard/commit/10712a515ba4c51045544e3624e3f84c7d1d78ca))

## [0.0.56](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.55...0.0.56) (2026-10-16)

### Features

* name, edit and role club users, and add a bonspiel admin role ([#345](https://github.com/CloudgateStudios/curling_scoreboard/issues/345)) ([7754cbd](https://github.com/CloudgateStudios/curling_scoreboard/commit/7754cbd6cc2b3fc3480773bc4439bfb6d59529f8))

### Bug Fixes

* show the mouse pointer on the warm room screen until it is still ([#341](https://github.com/CloudgateStudios/curling_scoreboard/issues/341)) ([3b66ccd](https://github.com/CloudgateStudios/curling_scoreboard/commit/3b66ccdb98c1f0404230b477f0431aac65b793e3))

## [0.0.55](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.54...0.0.55) (2026-10-15)

### Features

* preview mode for placing the score bug in OBS ([#340](https://github.com/CloudgateStudios/curling_scoreboard/issues/340)) ([d0daac7](https://github.com/CloudgateStudios/curling_scoreboard/commit/d0daac7c0a5ca8503c4a110c37f36485c1dba6d6))

## [0.0.54](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.53...0.0.54) (2026-10-15)

### Features

* show a display link's URL whenever its link is edited ([#339](https://github.com/CloudgateStudios/curling_scoreboard/issues/339)) ([454f145](https://github.com/CloudgateStudios/curling_scoreboard/commit/454f145b9c5e088b41d19e3fee5ecb47b730a54a))

## [0.0.53](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.52...0.0.53) (2026-10-15)

### Features

* allow changing team names during a game ([#335](https://github.com/CloudgateStudios/curling_scoreboard/issues/335)) ([d0ab209](https://github.com/CloudgateStudios/curling_scoreboard/commit/d0ab209be3eab9f029f98099604a260c0b5c7643))
* change what a display link shows, and reorganize the club page ([#338](https://github.com/CloudgateStudios/curling_scoreboard/issues/338)) ([51ae631](https://github.com/CloudgateStudios/curling_scoreboard/commit/51ae6318539e79bcea45f353e75302f52a864538))
* live score displays for OBS streams and the warm room ([#337](https://github.com/CloudgateStudios/curling_scoreboard/issues/337)) ([c30d6f2](https://github.com/CloudgateStudios/curling_scoreboard/commit/c30d6f2758981c3f4c65e40181016c68178d06a8))

### Bug Fixes

* keep the total scores as large as their space allows ([#336](https://github.com/CloudgateStudios/curling_scoreboard/issues/336)) ([fc3e0e8](https://github.com/CloudgateStudios/curling_scoreboard/commit/fc3e0e8d679a008c2c005069da4d259b2614f5c9))

## [0.0.52](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.51...0.0.52) (2026-10-12)

### Features

* delete an end entered by mistake ([#334](https://github.com/CloudgateStudios/curling_scoreboard/issues/334)) ([a4a096a](https://github.com/CloudgateStudios/curling_scoreboard/commit/a4a096a07266683cfc5f17dd1a1140f09fa648b9))
* post webhook results to Discord without notifications ([#333](https://github.com/CloudgateStudios/curling_scoreboard/issues/333)) ([0ba60cf](https://github.com/CloudgateStudios/curling_scoreboard/commit/0ba60cf501cff4a04e99ba999d0edde233b8907e))

## [0.0.51](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.50...0.0.51) (2026-10-11)

### Features

* let clubs write their own completed game webhook message ([#332](https://github.com/CloudgateStudios/curling_scoreboard/issues/332)) ([cb8dcad](https://github.com/CloudgateStudios/curling_scoreboard/commit/cb8dcad5f13c60a7605a9ead243824cdb70e2c79))

## [0.0.50](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.49...0.0.50) (2026-10-10)

### Features

* add scoreboard disconnection with admin PIN ([#331](https://github.com/CloudgateStudios/curling_scoreboard/issues/331)) ([58eb64b](https://github.com/CloudgateStudios/curling_scoreboard/commit/58eb64b1922429960bc5365bbb87d2d65ac8039f))
* admin cleanup, club and sheet management, custom rock colors ([#329](https://github.com/CloudgateStudios/curling_scoreboard/issues/329)) ([5f2f57b](https://github.com/CloudgateStudios/curling_scoreboard/commit/5f2f57b5ec988df1c32e6aacb4efbe48d2921878))
* order admin leagues by draw time and show the week's draws ([#328](https://github.com/CloudgateStudios/curling_scoreboard/issues/328)) ([e9f39f5](https://github.com/CloudgateStudios/curling_scoreboard/commit/e9f39f59f08a25ab114baa814cfd5ea4a56d3cc8))
* post completed games to a club webhook ([#330](https://github.com/CloudgateStudios/curling_scoreboard/issues/330)) ([6f9d59e](https://github.com/CloudgateStudios/curling_scoreboard/commit/6f9d59efaa1f7669d029bea98ecdd672a1a2ddb2))

## [0.0.49](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.48...0.0.49) (2026-10-09)

### Features

* add leagues to the scores API ([#323](https://github.com/CloudgateStudios/curling_scoreboard/issues/323)) ([8f4a03a](https://github.com/CloudgateStudios/curling_scoreboard/commit/8f4a03aed1be3d1c8f1b34624188e8170702bf8e))
* give paired scoreboards claims so they can read club settings ([#319](https://github.com/CloudgateStudios/curling_scoreboard/issues/319)) ([fcc8f01](https://github.com/CloudgateStudios/curling_scoreboard/commit/fcc8f01b5643f4dabd43c517f753a6f9b141f5dc))
* let clubs choose their rock colors ([#320](https://github.com/CloudgateStudios/curling_scoreboard/issues/320)) ([3211a0a](https://github.com/CloudgateStudios/curling_scoreboard/commit/3211a0a933c1887061644be02e0cbd48deaa8609))
* manage leagues and teams in the admin portal, with CSV import ([#321](https://github.com/CloudgateStudios/curling_scoreboard/issues/321)) ([9ac75c8](https://github.com/CloudgateStudios/curling_scoreboard/commit/9ac75c8057b9cf18aea7f2a2efa33b2cd5eba36d))
* report last stone in the first end for live games in the API ([#326](https://github.com/CloudgateStudios/curling_scoreboard/issues/326)) ([3d75600](https://github.com/CloudgateStudios/curling_scoreboard/commit/3d756003cf8dc1e4e3eb8fb9a480658729481293))
* show league team names under the colors when entering a score ([#327](https://github.com/CloudgateStudios/curling_scoreboard/issues/327)) ([73a29ca](https://github.com/CloudgateStudios/curling_scoreboard/commit/73a29ca31b61b17d657f5b3a29d683709e82841e))
* start league games on the scoreboard with teams picked per color ([#322](https://github.com/CloudgateStudios/curling_scoreboard/issues/322)) ([af91ac2](https://github.com/CloudgateStudios/curling_scoreboard/commit/af91ac209847e1f927a1e436baecd5253b825b46))

## [0.0.48](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.47...0.0.48) (2026-10-08)

### Bug Fixes

* show a game as live from the start and expire abandoned ones ([#318](https://github.com/CloudgateStudios/curling_scoreboard/issues/318)) ([c9be3a4](https://github.com/CloudgateStudios/curling_scoreboard/commit/c9be3a45515c2322b607fb69ff937c2bac18761b))

## [0.0.47](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.46...0.0.47) (2026-10-08)

### Features

* add a test page for the scores API ([#315](https://github.com/CloudgateStudios/curling_scoreboard/issues/315)) ([b32dcd3](https://github.com/CloudgateStudios/curling_scoreboard/commit/b32dcd35721d15dc611c57c005bff65c1a898dfc))
* report scoreboard app version and device status to the admin portal ([#316](https://github.com/CloudgateStudios/curling_scoreboard/issues/316)) ([471fa6d](https://github.com/CloudgateStudios/curling_scoreboard/commit/471fa6de6991c60f4113927903367a9a92feb819))

### Bug Fixes

* make the public API's CORS policy explicit ([#313](https://github.com/CloudgateStudios/curling_scoreboard/issues/313)) ([89a48be](https://github.com/CloudgateStudios/curling_scoreboard/commit/89a48be3d5cc4e588b3a2a0abc8b2fd650717c45))
* repair broken docs, editor config and admin lint ([#303](https://github.com/CloudgateStudios/curling_scoreboard/issues/303)) ([5cbb651](https://github.com/CloudgateStudios/curling_scoreboard/commit/5cbb651d2345f7afcc5131833abbad3254a1fa73))
* report the real reason a club admin account can't be created ([#311](https://github.com/CloudgateStudios/curling_scoreboard/issues/311)) ([11fda60](https://github.com/CloudgateStudios/curling_scoreboard/commit/11fda60e6b5d010c321e02f44ffdd3881d23c106))
* show the scoreboard as disconnected when its sheet stops accepting it ([#317](https://github.com/CloudgateStudios/curling_scoreboard/issues/317)) ([e224500](https://github.com/CloudgateStudios/curling_scoreboard/commit/e22450031079c7b034a3787aea2a45e61203c01c))

## [0.0.46](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.45...0.0.46) (2026-10-07)

### Bug Fixes

* make the API key migration and seed scripts run ([#302](https://github.com/CloudgateStudios/curling_scoreboard/issues/302)) ([b56ff5c](https://github.com/CloudgateStudios/curling_scoreboard/commit/b56ff5cf3edf63f83141a31e88bcd6ccc193c0a7))
* stop clients reading club API keys and listing pairing codes ([#300](https://github.com/CloudgateStudios/curling_scoreboard/issues/300)) ([a58063d](https://github.com/CloudgateStudios/curling_scoreboard/commit/a58063df719736880d172a8393d0ba60b18ae614))

## [0.0.45](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.44...0.0.45) (2026-09-24)

### Features

* reload scoreboards remotely after a web deploy ([#283](https://github.com/CloudgateStudios/curling_scoreboard/issues/283)) ([b8a2444](https://github.com/CloudgateStudios/curling_scoreboard/commit/b8a2444eda6137a931324d31a2dbf7c5641fcbb1))

## [0.0.44](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.43...0.0.44) (2026-09-23)

### Features

* align game setup dialog labels and controls ([#282](https://github.com/CloudgateStudios/curling_scoreboard/issues/282)) ([e84d168](https://github.com/CloudgateStudios/curling_scoreboard/commit/e84d1681aaecb49f0d3865f20146751f1bc5fd4d))
* build web app with WebAssembly and enable cross-origin isolation ([#275](https://github.com/CloudgateStudios/curling_scoreboard/issues/275)) ([e82a347](https://github.com/CloudgateStudios/curling_scoreboard/commit/e82a3478e3ebe447ae430af711056d4e85b6df9b))

### Bug Fixes

* correct admin permissions, error handling and formatting ([#251](https://github.com/CloudgateStudios/curling_scoreboard/issues/251)) ([1081b61](https://github.com/CloudgateStudios/curling_scoreboard/commit/1081b6192ea82229e47fcb3a6be963cc79849b29))
* do not record a scoring team for a blank end ([#253](https://github.com/CloudgateStudios/curling_scoreboard/issues/253)) ([e05aea0](https://github.com/CloudgateStudios/curling_scoreboard/commit/e05aea01b065ac69cd6a8ac2e497e06b45afd3f2))
* generate API keys and pairing codes with a secure RNG ([#250](https://github.com/CloudgateStudios/curling_scoreboard/issues/250)) ([091f572](https://github.com/CloudgateStudios/curling_scoreboard/commit/091f57240e6eeba894b789502bc12235951074b8))
* recalculate the hammer from every end instead of the last one ([#248](https://github.com/CloudgateStudios/curling_scoreboard/issues/248)) ([6d383d1](https://github.com/CloudgateStudios/curling_scoreboard/commit/6d383d17caeb6a4e41909897b5307048831b6d06))
* stop signed in clients reading every sheet in every club ([#249](https://github.com/CloudgateStudios/curling_scoreboard/issues/249)) ([da77a8a](https://github.com/CloudgateStudios/curling_scoreboard/commit/da77a8aa9e7706c527426d0469f689a94f128e87))
* stop the game start dialog overflowing on smaller displays ([#252](https://github.com/CloudgateStudios/curling_scoreboard/issues/252)) ([e5da2fd](https://github.com/CloudgateStudios/curling_scoreboard/commit/e5da2fd2dbee4b21a70df9bf96549f7f7aa1330b))

### Tests

* add Firestore security rule tests ([#256](https://github.com/CloudgateStudios/curling_scoreboard/issues/256)) ([424bdec](https://github.com/CloudgateStudios/curling_scoreboard/commit/424bdec960c6dae58edd570fd6cb353809fb4a6a))

### [0.0.43](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.42...0.0.43) (2026-09-16)


### Features

* update to flutter 3.47.4 ([#269](https://github.com/CloudgateStudios/curling_scoreboard/issues/269)) ([e41d1a4](https://github.com/CloudgateStudios/curling_scoreboard/commit/e41d1a4cbb7a3209fbe6722e4e6e18b3d7e154e9))

### [0.0.42](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.41...0.0.42) (2026-09-01)


### Bug Fixes

* handle dismissed score dialogs without crashing ([#246](https://github.com/CloudgateStudios/curling_scoreboard/issues/246)) ([b039df8](https://github.com/CloudgateStudios/curling_scoreboard/commit/b039df886314f1f06a917e7be1eea12dd401a13d))
* prevent frozen grey overlay when tapping an unplayed end ([#245](https://github.com/CloudgateStudios/curling_scoreboard/issues/245)) ([598e2f9](https://github.com/CloudgateStudios/curling_scoreboard/commit/598e2f9baebc37eefa6bc8802da7da7d7e16cfc1))
* stop the game start dialog being dismissed by the back button ([#247](https://github.com/CloudgateStudios/curling_scoreboard/issues/247)) ([eca3d7a](https://github.com/CloudgateStudios/curling_scoreboard/commit/eca3d7ae860ace12528c4e856003a1dae8f2e993))

### [0.0.41](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.40...0.0.41) (2026-08-13)

### [0.0.40](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.39...0.0.40) (2026-07-29)

### [0.0.39](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.38...0.0.39) (2026-07-29)


### Bug Fixes

* add BuildContext.l10n extension for translations_cleaner 0.2.x compatibility ([#221](https://github.com/CloudgateStudios/curling_scoreboard/issues/221)) ([ba4ffb8](https://github.com/CloudgateStudios/curling_scoreboard/commit/ba4ffb8723a104b1b77b0c3c26c2893ff897bd87))

### [0.0.38](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.37...0.0.38) (2026-06-05)


### Features

* add admin portal for club management ([#182](https://github.com/CloudgateStudios/curling_scoreboard/issues/182)) ([2d657b3](https://github.com/CloudgateStudios/curling_scoreboard/commit/2d657b3fbdab50ab50cc593ce15942a30ba28b23))
* add recent games section to club detail page ([#208](https://github.com/CloudgateStudios/curling_scoreboard/issues/208)) ([404afa0](https://github.com/CloudgateStudios/curling_scoreboard/commit/404afa064a360356f2c7db5fc638c13e9f6a3cd0))


### Bug Fixes

* scope web deploy workflows to app hosting target only ([#188](https://github.com/CloudgateStudios/curling_scoreboard/issues/188)) ([1a052e4](https://github.com/CloudgateStudios/curling_scoreboard/commit/1a052e4a8c8677fd720776c00e091c6060f6bb91))

### [0.0.37](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.36...0.0.37) (2026-05-30)


### Bug Fixes

* resolve Android build failures in version increment workflow ([#179](https://github.com/CloudgateStudios/curling_scoreboard/issues/179)) ([2a44a02](https://github.com/CloudgateStudios/curling_scoreboard/commit/2a44a024da4b346c4bc8dcca6810a4a9651ff618))

### [0.0.36](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.35...0.0.36) (2026-05-29)

### [0.0.35](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.34...0.0.35) (2026-05-29)


### Features

* add Cloud Functions REST API for live and historical game data ([#174](https://github.com/CloudgateStudios/curling_scoreboard/issues/174)) ([8dafb82](https://github.com/CloudgateStudios/curling_scoreboard/commit/8dafb82c37094bdfaaa519679f7a8dfffdd9d5e3))
* add Cloud Functions REST API for live and historical game data ([#176](https://github.com/CloudgateStudios/curling_scoreboard/issues/176)) ([8833109](https://github.com/CloudgateStudios/curling_scoreboard/commit/88331096cd44846c11d649d0834603fa1c4fdc6d))
* add club connection and Firebase integration ([#170](https://github.com/CloudgateStudios/curling_scoreboard/issues/170)) ([52cd85c](https://github.com/CloudgateStudios/curling_scoreboard/commit/52cd85cf05ea1a00954926d86e0d3c71d54e2da9))
* add dev data seed script ([#173](https://github.com/CloudgateStudios/curling_scoreboard/issues/173)) ([daf4684](https://github.com/CloudgateStudios/curling_scoreboard/commit/daf46848ca1041cc71212fd8fe62ab162c5a1dd2))
* add Firebase integration plan and model serialization ([#169](https://github.com/CloudgateStudios/curling_scoreboard/issues/169)) ([ec6c60b](https://github.com/CloudgateStudios/curling_scoreboard/commit/ec6c60b955bc527639ae544e1bee4699be86b281))
* add real-time game sync to Firestore ([#172](https://github.com/CloudgateStudios/curling_scoreboard/issues/172)) ([736ee74](https://github.com/CloudgateStudios/curling_scoreboard/commit/736ee7472da3febf0d8b1322150b530b0c359688))

### [0.0.34](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.33...0.0.34) (2026-05-27)

### [0.0.33](https://github.com/CloudgateStudios/curling_scoreboard/compare/0.0.32...0.0.33) (2026-05-27)


### Bug Fixes

* wrap flutter build in subshell to preserve working directory ([#165](https://github.com/CloudgateStudios/curling_scoreboard/issues/165)) ([318f271](https://github.com/CloudgateStudios/curling_scoreboard/commit/318f2718f08b8c5b344049ccab96fa84bd09f44f))

### [0.0.32](https://github.com/CloudgateStudios/curling_scoreboard_flutter/compare/0.0.31...0.0.32) (2026-03-16)

### [0.0.31](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.30...0.0.31) (2026-03-16)


### Features

* new icon ([#149](https://github.com/tomarra/curling_scoreboard_flutter/issues/149)) ([8490ccd](https://github.com/tomarra/curling_scoreboard_flutter/commit/8490ccd20a947671a570ba69c53027b2bf27e952))

### [0.0.30](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.29...0.0.30) (2026-02-09)


### Features

* add curling style scoreboard ([#136](https://github.com/tomarra/curling_scoreboard_flutter/issues/136)) ([8fc83df](https://github.com/tomarra/curling_scoreboard_flutter/commit/8fc83dfe698ccac5797d2f1eaa2630c503551d7c))
* update to flutter 3.38.9 ([#142](https://github.com/tomarra/curling_scoreboard_flutter/issues/142)) ([acf0bfd](https://github.com/tomarra/curling_scoreboard_flutter/commit/acf0bfdf8c1dc691660c4d4ada053f1409bbbc04))


### Bug Fixes

* update to flutter 3.38.5 ([#137](https://github.com/tomarra/curling_scoreboard_flutter/issues/137)) ([93d7a09](https://github.com/tomarra/curling_scoreboard_flutter/commit/93d7a09130fccf62168cb4888f40ab1120e4356b))

### [0.0.29](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.28...0.0.29) (2025-12-08)


### Features

* add LSFE indication ([#135](https://github.com/tomarra/curling_scoreboard_flutter/issues/135)) ([a2ce1a9](https://github.com/tomarra/curling_scoreboard_flutter/commit/a2ce1a9436ef5f1d217ca47bfb0dc0853a0cbef2))

### [0.0.28](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.27...0.0.28) (2025-12-02)


### Bug Fixes

* evaluate hammer after score edit ([#133](https://github.com/tomarra/curling_scoreboard_flutter/issues/133)) ([2aad5f8](https://github.com/tomarra/curling_scoreboard_flutter/commit/2aad5f8efe5d29a80eae42e5cde6c85c84e1d064))

### [0.0.27](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.26...0.0.27) (2025-11-29)


### Features

* update android build files ([#132](https://github.com/tomarra/curling_scoreboard_flutter/issues/132)) ([4c9893f](https://github.com/tomarra/curling_scoreboard_flutter/commit/4c9893f520308a707e91c7c7eabeb33329feab6b))

### [0.0.26](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.25...0.0.26) (2025-11-29)


### Features

* add version number in game start dialog ([#131](https://github.com/tomarra/curling_scoreboard_flutter/issues/131)) ([0834615](https://github.com/tomarra/curling_scoreboard_flutter/commit/0834615c150076c78844ccec41cd83e6f95b9a9e))
* blank ends don't need team selection ([#130](https://github.com/tomarra/curling_scoreboard_flutter/issues/130)) ([481b247](https://github.com/tomarra/curling_scoreboard_flutter/commit/481b247ed106f8dd9262bd9553f94a5f7f2c7b12))
* update to 3.35.4 ([#120](https://github.com/tomarra/curling_scoreboard_flutter/issues/120)) ([fb76d43](https://github.com/tomarra/curling_scoreboard_flutter/commit/fb76d43fea7b3eb26c5f2af609ccae5d7c0e67c3))
* update to flutter 3.35.0 ([#111](https://github.com/tomarra/curling_scoreboard_flutter/issues/111)) ([033cb6b](https://github.com/tomarra/curling_scoreboard_flutter/commit/033cb6b6d97389a4b442465fe30fffc7202fdc67))
* update to Flutter 3.35.2 ([#114](https://github.com/tomarra/curling_scoreboard_flutter/issues/114)) ([10bb66a](https://github.com/tomarra/curling_scoreboard_flutter/commit/10bb66a34bb4cd2b94a0c5e3a69e0b3723be5e0c))
* update to Flutter 3.38.3 ([#129](https://github.com/tomarra/curling_scoreboard_flutter/issues/129)) ([378c59a](https://github.com/tomarra/curling_scoreboard_flutter/commit/378c59af804d2f83e534653081d8137df572ce99))
* upgrade to flutter 3.35.3 ([#118](https://github.com/tomarra/curling_scoreboard_flutter/issues/118)) ([7527470](https://github.com/tomarra/curling_scoreboard_flutter/commit/75274700af5676f1cbbe02267216f004de4b71fd))

### [0.0.25](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.24...0.0.25) (2025-07-22)


### Features

* update to Flutter 3.32.7 ([#108](https://github.com/tomarra/curling_scoreboard_flutter/issues/108)) ([c447525](https://github.com/tomarra/curling_scoreboard_flutter/commit/c4475255e66188f8c35f30f6c4881049b7f33bea))
* upgrade to flutter 3.32.0 ([#93](https://github.com/tomarra/curling_scoreboard_flutter/issues/93)) ([0f39d7e](https://github.com/tomarra/curling_scoreboard_flutter/commit/0f39d7e6a81d35f5f9b2aafffd1f681205083762))
* upgrade to flutter 3.32.4 ([#101](https://github.com/tomarra/curling_scoreboard_flutter/issues/101)) ([de66155](https://github.com/tomarra/curling_scoreboard_flutter/commit/de661552d5e23341062a38ae50c991d750923a74))


### Bug Fixes

* adding tests ([#105](https://github.com/tomarra/curling_scoreboard_flutter/issues/105)) ([06f1d5b](https://github.com/tomarra/curling_scoreboard_flutter/commit/06f1d5bd548034e736372b021e2eb60db20a0d3f))

### [0.0.24](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.23...0.0.24) (2025-04-16)


### Features

* update to flutter 3.29.1 ([#88](https://github.com/tomarra/curling_scoreboard_flutter/issues/88)) ([a5d6b25](https://github.com/tomarra/curling_scoreboard_flutter/commit/a5d6b255cc91c5f1ddd64069a962f397cdd30b5e))
* update to Flutter 3.29.2 ([#89](https://github.com/tomarra/curling_scoreboard_flutter/issues/89)) ([650af19](https://github.com/tomarra/curling_scoreboard_flutter/commit/650af199fe6501ead3aac010cfba585845f79ee8))
* upgrade to flutter 3.29.3 ([#91](https://github.com/tomarra/curling_scoreboard_flutter/issues/91)) ([7fb9882](https://github.com/tomarra/curling_scoreboard_flutter/commit/7fb98824b347dd8644de94812d1640f566172793))

### [0.0.23](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.22...0.0.23) (2025-03-03)


### Bug Fixes

* update flutter gen package steps ([#87](https://github.com/tomarra/curling_scoreboard_flutter/issues/87)) ([fafaa6f](https://github.com/tomarra/curling_scoreboard_flutter/commit/fafaa6fbbd0c1df07317be6eb63c15394eeb1d5f))

### [0.0.22](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.21...0.0.22) (2025-02-14)


### Bug Fixes

* missed a build script change ([#86](https://github.com/tomarra/curling_scoreboard_flutter/issues/86)) ([43dd180](https://github.com/tomarra/curling_scoreboard_flutter/commit/43dd180ed68d320c241ce74c88c63980728b159a))

### [0.0.21](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.20...0.0.21) (2025-02-14)


### Bug Fixes

* update build scripts ([#85](https://github.com/tomarra/curling_scoreboard_flutter/issues/85)) ([9fdc39c](https://github.com/tomarra/curling_scoreboard_flutter/commit/9fdc39cc29837fc6f760be3c084bdb95f6efceee))

### [0.0.20](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.19...0.0.20) (2025-02-07)


### Features

* update flutter & visual updates ([#82](https://github.com/tomarra/curling_scoreboard_flutter/issues/82)) ([4fdcea3](https://github.com/tomarra/curling_scoreboard_flutter/commit/4fdcea3635447fc7ce68ce4fd0e647486307354c))

### [0.0.19](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.18...0.0.19) (2024-11-26)


### Features

* hammer detection & display ([#75](https://github.com/tomarra/curling_scoreboard_flutter/issues/75)) ([3f9505a](https://github.com/tomarra/curling_scoreboard_flutter/commit/3f9505a00871f95c38782c52a4147eca345aa6ae))

### [0.0.18](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.17...0.0.18) (2024-11-25)

### Bug Fixes

* allow for clean game reset with no scores ([3a21648](https://github.com/tomarra/curling_scoreboard_flutter/commit/3a21648290894f020eaa733a84fae01f7d4a8a41))

### [0.0.17](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.16...0.0.17) (2024-11-23)

### Features

- add start & end game flow ([#73](https://github.com/tomarra/curling_scoreboard_flutter/issues/73)) ([7cac76e](https://github.com/tomarra/curling_scoreboard_flutter/commit/7cac76e3fe82f15ed595ff0d482e25891827af6f))

### [0.0.16](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.15...0.0.16) (2024-11-18)

### Features

- game time over under clock ([#70](https://github.com/tomarra/curling_scoreboard_flutter/issues/70)) ([33d6346](https://github.com/tomarra/curling_scoreboard_flutter/commit/33d6346a7285990c4ff75512a83495563dba7a77))

### Bug Fixes

- bug fixes for over under clock timer ([#71](https://github.com/tomarra/curling_scoreboard_flutter/issues/71)) ([a0338d2](https://github.com/tomarra/curling_scoreboard_flutter/commit/a0338d277ea7227b05e79085370069b8dc4ceec1))

### [0.0.15](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.14...0.0.15) (2024-11-18)

### Features

- update end number to be bigger ([#69](https://github.com/tomarra/curling_scoreboard_flutter/issues/69)) ([4152031](https://github.com/tomarra/curling_scoreboard_flutter/commit/4152031bfe2b6ceebf15984b7aaf831d2385d017))

### [0.0.14](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.13...0.0.14) (2024-11-14)

### Features

- new finish game button ([#65](https://github.com/tomarra/curling_scoreboard_flutter/issues/65)) ([4a1586c](https://github.com/tomarra/curling_scoreboard_flutter/commit/4a1586cf20a20f4ec5231a8d6ddbc68aabb158be))
- update app bar buttons & dialog size ([#66](https://github.com/tomarra/curling_scoreboard_flutter/issues/66)) ([9ab8493](https://github.com/tomarra/curling_scoreboard_flutter/commit/9ab84934d40079685880122373cbbaa5d0c2b709))

### [0.0.13](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.12...0.0.13) (2024-11-13)

### [0.0.12](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.11...0.0.12) (2024-11-13)

### [0.0.11](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.10...0.0.11) (2024-11-13)

### [0.0.10](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.9...0.0.10) (2024-11-13)

### Features

- increase app bar and icon size ([#60](https://github.com/tomarra/curling_scoreboard_flutter/issues/60)) ([e86c2e8](https://github.com/tomarra/curling_scoreboard_flutter/commit/e86c2e89dba185cdd820fbe7515bf76e81d3bc3f))
- update edit score dialog ([5b526de](https://github.com/tomarra/curling_scoreboard_flutter/commit/5b526de369422e501a8ef4b11496121710073a53))

### Bug Fixes

- update colors to be more consistent ([#61](https://github.com/tomarra/curling_scoreboard_flutter/issues/61)) ([ca8de5a](https://github.com/tomarra/curling_scoreboard_flutter/commit/ca8de5a91ebf3e3ee357196da03af615527cd002))

### [0.0.9](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.8...0.0.9) (2024-11-13)

### Features

- update bundle ids ([#59](https://github.com/tomarra/curling_scoreboard_flutter/issues/59)) ([5e3cfc8](https://github.com/tomarra/curling_scoreboard_flutter/commit/5e3cfc89e9e91da550802ad14cf1180e64d8ed38))
- updated enter score dialog ([dd641ff](https://github.com/tomarra/curling_scoreboard_flutter/commit/dd641ff8188edaec4dc9c59f0d36e6f715a3b5ef))

### [0.0.8](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.7...0.0.8) (2024-11-12)

### Features

- Lot's of UI Changes ([#58](https://github.com/tomarra/curling_scoreboard_flutter/issues/58)) ([0ee7964](https://github.com/tomarra/curling_scoreboard_flutter/commit/0ee796421ff278717e1564748911945b606f5f85))

### Bug Fixes

- Minor UI Updates ([#57](https://github.com/tomarra/curling_scoreboard_flutter/issues/57)) ([4ea442b](https://github.com/tomarra/curling_scoreboard_flutter/commit/4ea442bc5162bc5e0e7ec4ff23d325d9bb1d6da2))

### [0.0.7](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.6...0.0.7) (2024-08-27)

### Features

- update to 3.24.1 ([#53](https://github.com/tomarra/curling_scoreboard_flutter/issues/53)) ([d03759f](https://github.com/tomarra/curling_scoreboard_flutter/commit/d03759feb36ad7c7b7cb890cf4105e3d7ce00d7c))

### [0.0.6](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.5...0.0.6) (2024-08-14)

### [0.0.5](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.4...0.0.5) (2024-02-17)

### Bug Fixes

- update flutter to 3.16.0 ([#36](https://github.com/tomarra/curling_scoreboard_flutter/issues/36)) ([5217c89](https://github.com/tomarra/curling_scoreboard_flutter/commit/5217c89acc02b59f45fda416378eb000fb36b126))

### [0.0.4](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.3...0.0.4) (2023-08-18)

### Features

- update text scaling for main scores ([#19](https://github.com/tomarra/curling_scoreboard_flutter/issues/19)) ([dc910ef](https://github.com/tomarra/curling_scoreboard_flutter/commit/dc910efd0dbfff4ea6762c48785bce48fe3fd918))

### [0.0.3](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.2...0.0.3) (2023-05-04)

### Features

- Add edit end dialog ([#5](https://github.com/tomarra/curling_scoreboard_flutter/issues/5)) ([3ecef5f](https://github.com/tomarra/curling_scoreboard_flutter/commit/3ecef5f85cf2fc36746d41655901dfd0a1e858b8))
- add labels to edit score dialog ([#13](https://github.com/tomarra/curling_scoreboard_flutter/issues/13)) ([d31d52d](https://github.com/tomarra/curling_scoreboard_flutter/commit/d31d52da06375d76ed78d65932589569127dde50))
- add version label in settings ([#16](https://github.com/tomarra/curling_scoreboard_flutter/issues/16)) ([238d9dd](https://github.com/tomarra/curling_scoreboard_flutter/commit/238d9ddc407acaa63e5e97c89f22a5fbf5c75231))
- getting scoreboard working the full width ([#7](https://github.com/tomarra/curling_scoreboard_flutter/issues/7)) ([3bd1e64](https://github.com/tomarra/curling_scoreboard_flutter/commit/3bd1e64f3dfcd0877ee7e4ff855e5d6b9fcee1e2))
- ui updates and more refactoring ([#11](https://github.com/tomarra/curling_scoreboard_flutter/issues/11)) ([bf3602f](https://github.com/tomarra/curling_scoreboard_flutter/commit/bf3602fe8117b4f71171effaa9e2bbf62e79964d))
- update the edit dialog to show correct state ([#15](https://github.com/tomarra/curling_scoreboard_flutter/issues/15)) ([9a417e2](https://github.com/tomarra/curling_scoreboard_flutter/commit/9a417e28a487f8e76755e31d4913a1d4aa0a3cbd))

### Bug Fixes

- better scaling for big score boxes ([#12](https://github.com/tomarra/curling_scoreboard_flutter/issues/12)) ([0d55daa](https://github.com/tomarra/curling_scoreboard_flutter/commit/0d55daa26b4a1585ffabc12c553dcd4268f77b67))
- naming cleanup and size fixes ([#8](https://github.com/tomarra/curling_scoreboard_flutter/issues/8)) ([f1b2ade](https://github.com/tomarra/curling_scoreboard_flutter/commit/f1b2ade8228d81a499c18cacf6645e69128b68cf))
- update add score dialog to show state ([#3](https://github.com/tomarra/curling_scoreboard_flutter/issues/3)) ([9e42442](https://github.com/tomarra/curling_scoreboard_flutter/commit/9e424423d1f7460b8391ee3214428bd23a1bbe70))
- update labels for edit score dialog ([#14](https://github.com/tomarra/curling_scoreboard_flutter/issues/14)) ([c528856](https://github.com/tomarra/curling_scoreboard_flutter/commit/c528856af06dd546e7a6666638117e5c9c788cc7))
- use localizations instead of hard coded strings ([#10](https://github.com/tomarra/curling_scoreboard_flutter/issues/10)) ([c369803](https://github.com/tomarra/curling_scoreboard_flutter/commit/c3698031f5b873aebf944ec4e01f1b06a2d75f32))

### [0.0.2](https://github.com/tomarra/curling_scoreboard_flutter/compare/0.0.1...0.0.2) (2023-05-02)
