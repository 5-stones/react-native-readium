

# [6.0.0-rc.0](https://github.com/5-stones/react-native-readium/compare/v5.3.0...v6.0.0-rc.0) (2026-12-23)


### Bug Fixes

* **android:** build with the app's NDK version ([f0bede4](https://github.com/5-stones/react-native-readium/commit/f0bede408729acf63a0b76c05de386adaf648871))
* **android:** make pinch-to-zoom smoother in PDFs ([4176187](https://github.com/5-stones/react-native-readium/commit/4176187cb01f3b39a154457afac0907926843d73))
* **android:** turn pdf pages on edge taps, as in the epub reader ([f5cd30c](https://github.com/5-stones/react-native-readium/commit/f5cd30cc81bc8a20940ea54ceeb6261e64df5809))
* **ios:** raise resource bundles below the app's minimum iOS version ([6bcb4e8](https://github.com/5-stones/react-native-readium/commit/6bcb4e86657c26a97a448e5fbb63ccb5908bda7b))
* **ios:** update Readium to 3.11.1 and keep PDFs scrolling ([175f264](https://github.com/5-stones/react-native-readium/commit/175f26454d3d580effd5f14020516a2491ecfb54))


### Features

* **android, ios, web:** remove deprecated names ([9bb90ae](https://github.com/5-stones/react-native-readium/commit/9bb90ae8368f8224146f8aea3f72148d6594c8da))
* **android, ios:** support react-native 0.87 ([f76a4f2](https://github.com/5-stones/react-native-readium/commit/f76a4f24273af2a632651623fc7a3dd4e897e6d0))
* **android:** update Readium to 3.4.0 and support scroll for PDFs ([fa2be46](https://github.com/5-stones/react-native-readium/commit/fa2be46217e8928d75b1c408c204168df3a2f201))


### BREAKING CHANGES

* **android, ios, web:** `columnCount` no longer accepts '1' and '2'; use 'one'
and 'two'. The types `File`, `DecorationGroups` and
`ReaderColumnCountLegacy` are gone; use `ReadiumFile`,
`DecorationGroup[]` and `ReaderColumnCount`. On web, `nextPage()` and
`prevPage()` are gone; use `goForward()` and `goBackward()`.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* **android:** requires compileSdkVersion 37 and Android Gradle
Plugin 9.1 or later. PDF positions saved on Android by earlier versions
reopen one page too far. PDFs are paginated when `scroll` is false,
which Android used to ignore.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
* **android, ios:** requires react-native 0.87 or later and
react-native-nitro-modules 0.37.2 or later.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

# [5.3.0](https://github.com/5-stones/react-native-readium/compare/v5.2.0...v5.3.0) (2026-10-14)

### Bug Fixes

- **android:** accept file:// URLs as well as paths ([12486f6](https://github.com/5-stones/react-native-readium/commit/12486f6c0f53c5e39c9637a6e7c70f1810601e9c))
- **android:** decode percent-escapes in file:// URLs ([d662e8c](https://github.com/5-stones/react-native-readium/commit/d662e8cd579ed11554ae30fbdc7b0a231a760524))
- **android:** leave safe areas to the app, and give the page a margin ([2213b37](https://github.com/5-stones/react-native-readium/commit/2213b3726b7d830bbdcffa6ac806aeddd0e81ace))
- **ios, android:** core follow-ups for content protection ([8e8684f](https://github.com/5-stones/react-native-readium/commit/8e8684f5a6fdf82a664fda5d9efc302a3758f020))
- **ios:** report missing files instead of crashing, and show real text ([5c1d76d](https://github.com/5-stones/react-native-readium/commit/5c1d76df42b8ace3234e07f0a43574f18eef11e2))
- **ios:** retain the DirectionalNavigationAdapter so edge taps turn pages ([e185ecf](https://github.com/5-stones/react-native-readium/commit/e185ecf971fe9e8808f9bcba16fdba0dcc388035))
- require compatible Nitro modules peer ([cf748c6](https://github.com/5-stones/react-native-readium/commit/cf748c68db3c47a0324e11cfb0b0827cc788fd3d))
- respect React Native architecture filters ([99122fe](https://github.com/5-stones/react-native-readium/commit/99122fed697ce4ba8b7610693162b9d2ee0ee85c))
- **web:** give the publication's base url an origin ([47d01b9](https://github.com/5-stones/react-native-readium/commit/47d01b9b86a6bc395248ce7521f1076258f37765))
- **web:** report a url no navigator can open ([b37dd1e](https://github.com/5-stones/react-native-readium/commit/b37dd1e382d4ca47e6deac08e87afad3265ea251))
- **web:** send the preferences the navigator understands ([0801627](https://github.com/5-stones/react-native-readium/commit/08016277507f2cb3e9a5de2ac5132f376c9ca1d8))

### Features

- **android, ios, web:** resolve a publication's location on demand ([9a01a08](https://github.com/5-stones/react-native-readium/commit/9a01a08901333b853391aa66e0e887ee690786ea))
- **android:** turn pages by tapping the left and right edges of an epub ([b3952ca](https://github.com/5-stones/react-native-readium/commit/b3952ca42ca9811f23b7c9c306a26fa90cc678ae))
- **ios, android, web:** content protection events, credentials, and open tracking ([f862da5](https://github.com/5-stones/react-native-readium/commit/f862da56ceadcb8e0a405ed62fe16d378eeda671))
- **ios, android:** allow host apps to register content protections ([315fefd](https://github.com/5-stones/react-native-readium/commit/315fefd0b047c183a5952bc8f5d92d4665892e54)), closes [#9](https://github.com/5-stones/react-native-readium/issues/9)
- same publication error message on every platform ([26e6dd7](https://github.com/5-stones/react-native-readium/commit/26e6dd7701adc268ca2a5ce7008db27b8b26e490))
- **web:** highlight text, with the selection menu the library draws ([d78851f](https://github.com/5-stones/react-native-readium/commit/d78851f701c63d024d1bbce869414905850f163d))

# [5.2.0](https://github.com/5-stones/react-native-readium/compare/v5.1.1...v5.2.0) (2026-09-28)

### Features

- **web, apps, components, android, ios:** onPublicationReady and onPreferencesChanged report capabilities based on isEffective ([6b3f29c](https://github.com/5-stones/react-native-readium/commit/6b3f29cceafdd884de6bfae308c7ae28fdc1972c))

## [5.1.1](https://github.com/5-stones/react-native-readium/compare/v5.1.0...v5.1.1) (2026-09-01)

### Bug Fixes

- **web:** when zooming, maintain position and render all visible pages ([c871202](https://github.com/5-stones/react-native-readium/commit/c8712026c7f7795af5172ae80ccf97cc080c5506))

# [5.1.0](https://github.com/5-stones/react-native-readium/compare/v5.0.0...v5.1.0) (2026-08-31)

### Bug Fixes

- **ios, web, android:** fix locator specs to match readium spec ([9194c78](https://github.com/5-stones/react-native-readium/commit/9194c78b609cf70f59d3e32545ad0ba18aab9d9d))
- **web:** build navigator locators through Locator.deserialize ([5ccc353](https://github.com/5-stones/react-native-readium/commit/5ccc353676a9458ec3860cd705a901440e16a00b))

### Features

- **web, apps, components, android, ios:** zoom in and out on pdfs ([84d14b5](https://github.com/5-stones/react-native-readium/commit/84d14b57af7dbf0eb0269086ed7a24e594db7755))

# [5.0.0](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.19...v5.0.0) (2026-08-19)

### Features

- **android, ios, web:** implement support for pdf. ([ffcc554](https://github.com/5-stones/react-native-readium/commit/ffcc554018269df225254af211788e5e7a7b6610))
- **android, ios, web:** upgrade readium sdk versions ([64bc70c](https://github.com/5-stones/react-native-readium/commit/64bc70cb71db28fdf892111997e447a9ddd72be2))
- **ios, android, web:** upgrade readium for ios to 3.11.0, android to 3.3.0 and web to latest dependencies. ([e129b27](https://github.com/5-stones/react-native-readium/commit/e129b275538c9608eccab3b442f2ab67a23ba2f6))

# [5.0.0-rc.19](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.18...v5.0.0-rc.19) (2026-08-17)

### Bug Fixes

- **ios:** when the file url changes, clean up the old readerView and open the new file ([#123](https://github.com/5-stones/react-native-readium/issues/123)) ([c023450](https://github.com/5-stones/react-native-readium/commit/c023450580b23b554cc45bad98d64c409733d5ba))

# [5.0.0-rc.18](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.17...v5.0.0-rc.18) (2026-08-13)

### Bug Fixes

- **ios:** fix an install issue with newer versions of react-native ([0e25237](https://github.com/5-stones/react-native-readium/commit/0e252375866753e32e18f80733b700abb4d0d992))

### Features

- **search:** implement search for epubs ([#120](https://github.com/5-stones/react-native-readium/issues/120)) ([409db38](https://github.com/5-stones/react-native-readium/commit/409db38512ace697f6b62ba5fa368173312f86f5))

# [5.0.0-rc.17](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.16...v5.0.0-rc.17) (2026-03-05)

### Features

- **android:** upgrade nitrogen to fix android issues ([3354e7e](https://github.com/5-stones/react-native-readium/commit/3354e7eb49b0594113a62c914719b2fd14e393a6))

# [5.0.0-rc.16](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.15...v5.0.0-rc.16) (2026-02-26)

### Bug Fixes

- **web:** sanitize initialLocation for back compat with old locators lacking position ([cbcf45f](https://github.com/5-stones/react-native-readium/commit/cbcf45f7a448540d80830cbc458652d8b02c7cbb))

# [5.0.0-rc.15](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.14...v5.0.0-rc.15) (2026-02-25)

### Bug Fixes

- **web:** fix an issue with the web build due to newer [@readium](https://github.com/readium) versions ([c1e9026](https://github.com/5-stones/react-native-readium/commit/c1e90269f2e9762aa30275e3b6569db508b5fea9))
- **web:** fix various issues with readium web by upgrading the readium packages ([52dc0c4](https://github.com/5-stones/react-native-readium/commit/52dc0c443db251819f18675b8e982dad45c29396))

# [5.0.0-rc.14](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.13...v5.0.0-rc.14) (2026-02-25)

### Bug Fixes

- **android, ios:** unify sepia theme colors across platforms ([1e92b3a](https://github.com/5-stones/react-native-readium/commit/1e92b3a1a957f558da55ded6839efc62ff6ca076))

# [5.0.0-rc.13](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.12...v5.0.0-rc.13) (2026-02-25)

### Bug Fixes

- **web:** fix an issue with improper navigator teardown on web ([76fe730](https://github.com/5-stones/react-native-readium/commit/76fe7308b563f9b3ecc93615613015261f3eabcd))

# [5.0.0-rc.12](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.11...v5.0.0-rc.12) (2026-02-25)

### Features

- **android, ios, web:** replace location prop with imperative goTo() ref method ([0ce0635](https://github.com/5-stones/react-native-readium/commit/0ce06355060c69736afb8d81cfb7dfe2a18be9b5))

### BREAKING CHANGES

- **android, ios, web:** Navigation is now imperative only via ref.current.goTo(locator), matching the
  existing goForward()/goBackward() pattern. The useLocationObserver hook (web) is removed. Initial
  position on mount is still handled via File.initialLocation.

# [5.0.0-rc.11](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.10...v5.0.0-rc.11) (2026-02-25)

### Bug Fixes

- **web:** do not ignore location changes within hrefs and containing totalProgression (as bookmarks might) ([c5272f7](https://github.com/5-stones/react-native-readium/commit/c5272f7f87182a6900ee95e1ad967d5bf12c91bb))
- **web:** if the manifests links to positions, use those for the positionArray ([48b9503](https://github.com/5-stones/react-native-readium/commit/48b9503251c68ad47246a43796e0dbd1183e8a41))

# [5.0.0-rc.10](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.9...v5.0.0-rc.10) (2026-02-24)

### Features

- **android, ios, web:** reimplement nested sub-navigation for ToC in nitro ([79c3329](https://github.com/5-stones/react-native-readium/commit/79c33297e28c47a024c3f2d07d2ba961781bff2d))

### BREAKING CHANGES

- **android, ios, web:** Several fields dropped from Link (templated, type, height, width, bitrate,
  duration, alternates). `rel`s changed from `Set<string>` to `string[]`

# [5.0.0-rc.9](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.8...v5.0.0-rc.9) (2026-02-19)

### Bug Fixes

- **android:** fix an issue with 16kb page sizes on android ([630e3b7](https://github.com/5-stones/react-native-readium/commit/630e3b73441ac4fcb6226303672fd7a97acd2d17))

# [5.0.0-rc.8](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.7...v5.0.0-rc.8) (2026-02-17)

### Bug Fixes

- **android:** fix runtime exception due to incorrect thread access ([f82c3f7](https://github.com/5-stones/react-native-readium/commit/f82c3f7afc3e6dbe52136e7a0a07b7730817d29b))

# [5.0.0-rc.7](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.6...v5.0.0-rc.7) (2026-02-17)

### Bug Fixes

- **android, ios:** cleanup reader views when unmounted ([e5e72a6](https://github.com/5-stones/react-native-readium/commit/e5e72a65d9b4a84dc6b87cd9d7d2bedeb55e3736))

# [5.0.0-rc.6](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.5...v5.0.0-rc.6) (2026-02-12)

### Bug Fixes

- **android:** fix an issue with android where switching between epubs wasn't working ([f3062a5](https://github.com/5-stones/react-native-readium/commit/f3062a5c3390c878772f460571e980fa4d8bb292))

# [5.0.0-rc.5](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.4...v5.0.0-rc.5) (2026-02-12)

### Bug Fixes

- **android, ios:** fix an issue with fragment parsing and remove dead code ([5fe514d](https://github.com/5-stones/react-native-readium/commit/5fe514d6856f945781c06e6f65ffe33399be461e))

# [5.0.0-rc.4](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.3...v5.0.0-rc.4) (2026-02-12)

### Bug Fixes

- **android, ios:** fix an selectionAction props causing rendering issues ([1d1ff03](https://github.com/5-stones/react-native-readium/commit/1d1ff039fe06150e14806244c4193a77c8df4acf))

# [5.0.0-rc.3](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.2...v5.0.0-rc.3) (2026-02-12)

### Bug Fixes

- **ios:** fix an install issue due to missing scripts in the npm distribution ([04388a3](https://github.com/5-stones/react-native-readium/commit/04388a33352a6fe3fe8f8933644f89b04f98807b))

# [5.0.0-rc.2](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.1...v5.0.0-rc.2) (2026-02-12)

### Features

- **ios, android:** fix some runtime errors, add install helper scripts, update docs ([7e8bbad](https://github.com/5-stones/react-native-readium/commit/7e8bbad39c20c3f46ffb419140df81dbfe18254a))

### BREAKING CHANGES

- **ios, android:** update your Podfile and use the `readium_pods` and `readium_post_install` helpers

# [5.0.0-rc.1](https://github.com/5-stones/react-native-readium/compare/v5.0.0-rc.0...v5.0.0-rc.1) (2026-02-11)

### Features

- **android, ios:** add the ability to manage decorators ([8cdfa74](https://github.com/5-stones/react-native-readium/commit/8cdfa745a685937ebc256439ac2e9f13e1480ee6))
- **android, ios:** update implementation to use nitro ([53c5e4c](https://github.com/5-stones/react-native-readium/commit/53c5e4cb2d3ecc42ea41b936d04aa846d86cb68e))

### BREAKING CHANGES

- **android, ios:** you'll need to add `react-native-nitro-modules` which is now a
  react-native-nitro-modules of this library

# [5.0.0-rc.0](https://github.com/5-stones/react-native-readium/compare/v4.0.1...v5.0.0-rc.0) (2026-01-20)

### Bug Fixes

- **web:** fix typescript errors in web ([f8c1137](https://github.com/5-stones/react-native-readium/commit/f8c1137af8a0cc7a76e94aca21ca2b8adbce49e6))
- **web:** update stylesheet urls to avoid redirect issue ([#98](https://github.com/5-stones/react-native-readium/issues/98)) ([005274d](https://github.com/5-stones/react-native-readium/commit/005274d59fd6260f4ac7579cfa1220cff72fb105))

### Features

- **android, example, src:** upgrade library to be compatible with react-native 0.83.x ([13df342](https://github.com/5-stones/react-native-readium/commit/13df342d29e6a461743d052c43286950790c8b3a))
- **android, ios, web:** emit all book metadata via onPublicationReady callback ([d99a813](https://github.com/5-stones/react-native-readium/commit/d99a8134d03979c637e935be506ecb0e808589e8)), closes [#67](https://github.com/5-stones/react-native-readium/issues/67)
- **android, web:** add page numbers on android and web for parity with ios ([3931e6e](https://github.com/5-stones/react-native-readium/commit/3931e6ebf36b087ce2738384fb99a2b06934ef57)), closes [#25](https://github.com/5-stones/react-native-readium/issues/25)
- **android:** upgrade kotlin-toolkit to v3.1 ([#103](https://github.com/5-stones/react-native-readium/issues/103)) ([4dba322](https://github.com/5-stones/react-native-readium/commit/4dba32209bf23740242205baaf7f3f0841522cc1))
- **apps:** split the web and native examples into separate apps for clarity ([cd80ec1](https://github.com/5-stones/react-native-readium/commit/cd80ec1cbfcc7f35c2fdfc865a4d1567c1a44b1f))
- **ios:** upgrade ios implementation to use v3 of readiums swift-toolkit ([#96](https://github.com/5-stones/react-native-readium/issues/96)) ([db56fba](https://github.com/5-stones/react-native-readium/commit/db56fba6d801d42f288b69a5b4d3e507a08c463d))
- **web:** migrate from @d-i-t-a/reader to readium's ts-toolkit ([cac915d](https://github.com/5-stones/react-native-readium/commit/cac915deb74d243d25f4f6298f4eb52d9029ca57))

### BREAKING CHANGES

- **android, ios, web:** onTableOfContents has been removed and replaced with onPublicationReady
- **web:** while the migration from @d-i-t-a/reader to ts-toolkit should be mostly
  transparent, you should verify that everything in your app is working properly.
- **ios:** Old v2.6 pods are not compatible anymore with this version. You should update Podfile and use v3.5 pods
- **ios:** [Migration of HREFs and Locators (bookmarks, annotations, etc.)](https://github.com/readium/swift-toolkit/blob/develop/docs/Migration%20Guide.md#migration-of-hrefs-and-locators-bookmarks-annotations-etc)

Co-authored-by: tyukesz <nagy.szabolcs@sonrisa.hu>

## [4.0.1](https://github.com/5-stones/react-native-readium/compare/v4.0.0...v4.0.1) (2025-09-12)

### Bug Fixes

- **android:** ensure we don't reset preferences on updates ([#91](https://github.com/5-stones/react-native-readium/issues/91)) ([ce96f13](https://github.com/5-stones/react-native-readium/commit/ce96f1388987ceda90e7ef9251705d6787b51b3b))

# [4.0.0](https://github.com/5-stones/react-native-readium/compare/v3.0.2...v4.0.0) (2025-09-08)

### Bug Fixes

- **android, ios:** Improve detection of Links when changing navigator location ([#82](https://github.com/5-stones/react-native-readium/issues/82)) ([9bc2e4a](https://github.com/5-stones/react-native-readium/commit/9bc2e4acc59af0c915fbddaad3375daa3f0b017d))
- **ios:** add guards to superview and viewControllers to avoid crash ([#90](https://github.com/5-stones/react-native-readium/issues/90)) ([a85a065](https://github.com/5-stones/react-native-readium/commit/a85a065dc8956c5a03f59f2be379e6ee7f1e02ae))

### Features

- **ios, android, web:** Move from deprecated UserSettings API to the new Preferences API ([#80](https://github.com/5-stones/react-native-readium/issues/80)) ([784f7fe](https://github.com/5-stones/react-native-readium/commit/784f7fe072f12bfdc8ff8e8c2ea1109e007619a0)), closes [#79](https://github.com/5-stones/react-native-readium/issues/79)

### BREAKING CHANGES

- **ios, android, web:** This update moves the library to the newer Preferences API for managing the reader font size, theme, etc.

## [3.0.2](https://github.com/5-stones/react-native-readium/compare/v3.0.1...v3.0.2) (2025-05-20)

## [3.0.1](https://github.com/5-stones/react-native-readium/compare/v3.0.0...v3.0.1) (2025-03-05)

### Bug Fixes

- **android:** fix android build errors in newer versions of react-native ([487febb](https://github.com/5-stones/react-native-readium/commit/487febbb7ef7e16fc39db3594bbef10a61f28b07))

# [3.0.0](https://github.com/5-stones/react-native-readium/compare/v2.0.2...v3.0.0) (2025-02-11)

### Bug Fixes

- **android:** remove tap toggles ui visibility ([81ca01a](https://github.com/5-stones/react-native-readium/commit/81ca01a4f38e2fb451023ce4aae31985f3613eb1))

### BREAKING CHANGES

- **android:** Tapping will no longer toggle the system ui visibility.

## [2.0.2](https://github.com/5-stones/react-native-readium/compare/v2.0.1...v2.0.2) (2024-10-08)

### Bug Fixes

- **web:** Handle location not defined in reading order ([080b4a9](https://github.com/5-stones/react-native-readium/commit/080b4a911bea77ae174face2cf24b90ae0d58b32))

## [2.0.1](https://github.com/5-stones/react-native-readium/compare/v2.0.0...v2.0.1) (2024-10-03)

### Bug Fixes

- **web:** estimate the totalProgression if it is not provided ([3d849dc](https://github.com/5-stones/react-native-readium/commit/3d849dc01cb23298acdfbfecead84c084bd4b1b2))

# [2.0.0](https://github.com/5-stones/react-native-readium/compare/v2.0.0-rc.2...v2.0.0) (2024-09-10)

### Bug Fixes

- **web:** update reader when file url changes ([21eda29](https://github.com/5-stones/react-native-readium/commit/21eda2950ba01469220549387bbfc9f74b2e9047))

# [2.0.0-rc.2](https://github.com/5-stones/react-native-readium/compare/v2.0.0-rc.1...v2.0.0-rc.2) (2024-07-29)

### Bug Fixes

- **android:** don't set the brightness of the activity. instead rely on device/app settings ([8af916b](https://github.com/5-stones/react-native-readium/commit/8af916b86a3c42a9abc02a63aa239fa6e8c4e8a5))
- **readiumview:** fix an issue when no forwardRef is passed on Android ([bbc1967](https://github.com/5-stones/react-native-readium/commit/bbc1967d0278db6ba1af4948f5afd67d2a4d12b5))
- **ReadiumView:** fix react warning regarding forwardRefs ([45792e6](https://github.com/5-stones/react-native-readium/commit/45792e6f92e9526282c1fc2e6d5f8f57e199ecd7))

# [2.0.0-rc.0](https://github.com/5-stones/react-native-readium/compare/v1.2.1...v2.0.0-rc.0) (2024-07-26)

### Features

- **android, example:** upgrade react-native support to 0.74.3 and android to kotlin-toolkit@2.4.1 ([1479382](https://github.com/5-stones/react-native-readium/commit/1479382214d1acd59d7f76690d933459c745c5c7))

## [1.2.1](https://github.com/5-stones/react-native-readium/compare/v1.2.0...v1.2.1) (2023-05-10)

### Bug Fixes

- **web:** restructure reader imports in order to fix SSR ([37a2e6a](https://github.com/5-stones/react-native-readium/commit/37a2e6ae8380b902f8e2b38b46e027b1965bfde6))

# [1.2.0](https://github.com/5-stones/react-native-readium/compare/v1.1.0...v1.2.0) (2022-12-14)

### Features

- **web:** remove next and previous buttons in favor of a ref api ([0e03366](https://github.com/5-stones/react-native-readium/commit/0e033667eef2abf06dfb949ef831b68f9dc51d2c))

# [1.1.0](https://github.com/5-stones/react-native-readium/compare/v1.0.4...v1.1.0) (2022-12-10)

### Features

- **web:** add basic web implementation and example ([d55a457](https://github.com/5-stones/react-native-readium/commit/d55a457b71213de4536294709788b50b74076622))

## [1.0.4](https://github.com/5-stones/react-native-readium/compare/v1.0.3...v1.0.4) (2022-12-06)

### Bug Fixes

- **android:** fix an issue resulting in initial android settings not being applied correctly ([9f48874](https://github.com/5-stones/react-native-readium/commit/9f488746759f51effdbf62b3da1ffe036369bffd))

## [1.0.3](https://github.com/5-stones/react-native-readium/compare/v1.0.2...v1.0.3) (2022-12-05)

### Bug Fixes

- **android, ios:** allow location and initialLocation to be either Link or Locator objects ([ebc1030](https://github.com/5-stones/react-native-readium/commit/ebc103075d305bcdf8db263d7455d5b07536288b))

## [1.0.2](https://github.com/5-stones/react-native-readium/compare/v1.0.1...v1.0.2) (2022-12-01)

### Bug Fixes

- **android:** fix android release builds by adding networking security config ([f9b0ff8](https://github.com/5-stones/react-native-readium/commit/f9b0ff80676f9e673352546857faab2163e8a1bb))

## [1.0.1](https://github.com/5-stones/react-native-readium/compare/v1.0.0...v1.0.1) (2022-12-01)

### Bug Fixes

- **android:** update readium dependencies to deal with removed nanohttpd dependency ([764f6eb](https://github.com/5-stones/react-native-readium/commit/764f6ebc1de0ddd509b7ca89dd736eace4348d3d))

# [1.0.0](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.10...v1.0.0) (2022-08-22)

# [1.0.0-alpha.10](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.9...v1.0.0-alpha.10) (2022-04-05)

### Bug Fixes

- **android, ios:** fix an issue with background color not staying in sync with appearance setting ([fca2f8e](https://github.com/5-stones/react-native-readium/commit/fca2f8e20e3ed0b5558caf1b3f2abd5f4f8bb3d5))

# [1.0.0-alpha.9](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.8...v1.0.0-alpha.9) (2022-04-01)

### Bug Fixes

- **locator:** update the Locator interface to represent the minimum data required ([61c8be1](https://github.com/5-stones/react-native-readium/commit/61c8be1073e92a9c408ecde995e764502f2a5538))

### Features

- **android, ios, example:** add the ability to register to receive the table of contents ([94ef6ae](https://github.com/5-stones/react-native-readium/commit/94ef6ae790efe53cce8b3b945bfc4f0bd712e178))

# [1.0.0-alpha.8](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.7...v1.0.0-alpha.8) (2022-03-31)

### Bug Fixes

- **android:** fix an issue with android crashing due to a "no view found for id" exception ([5440662](https://github.com/5-stones/react-native-readium/commit/54406625dfbca5c1dcfa23030df8325d53d2ddbb))

# [1.0.0-alpha.7](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.6...v1.0.0-alpha.7) (2022-03-31)

### Bug Fixes

- **android:** fix a race-condition with the settings prop causing crashes ([11ebde3](https://github.com/5-stones/react-native-readium/commit/11ebde35184622ff045a41e8f971b46a389c0dc0))

# [1.0.0-alpha.6](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.5...v1.0.0-alpha.6) (2022-03-29)

### Features

- **android:** strip the 'file://' prefix from the path if it's passed ([1171f1e](https://github.com/5-stones/react-native-readium/commit/1171f1e2ec553f51c7be1aa1b3973433f3bd6939))

# [1.0.0-alpha.5](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.4...v1.0.0-alpha.5) (2022-03-28)

### Bug Fixes

- **android:** remove unused exoplayer deps to prevent conflicts with other projects ([96086b4](https://github.com/5-stones/react-native-readium/commit/96086b4cf0305b9799b6c632c4c6e57422375479))

# [1.0.0-alpha.4](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.3...v1.0.0-alpha.4) (2022-03-24)

### Bug Fixes

- **ios:** fix an issue causing crash when used in conjunction with react-native-screens ([d250bf8](https://github.com/5-stones/react-native-readium/commit/d250bf8294e133a7fd29d3eb92e68f9682f46f63))

# [1.0.0-alpha.3](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.2...v1.0.0-alpha.3) (2022-03-24)

### Bug Fixes

- **ios:** add ios.deployment_target of 13.0 ([ca1b199](https://github.com/5-stones/react-native-readium/commit/ca1b199bae3dea3347aed26135f1e1de61c61fff))

# [1.0.0-alpha.2](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.1...v1.0.0-alpha.2) (2022-03-24)

### Bug Fixes

- **podspec:** specify swift version in podspec ([cc7d7cd](https://github.com/5-stones/react-native-readium/commit/cc7d7cd8ae7fc65623b06825f0431b7b79612ec1))

### Features

- **ios, android:** remove unused dependencies and code ([1d35cdd](https://github.com/5-stones/react-native-readium/commit/1d35cdd6ba9bfda33f72381bb880cb4a401e4154))

# [1.0.0-alpha.1](https://github.com/5-stones/react-native-readium/compare/v1.0.0-alpha.0...v1.0.0-alpha.1) (2022-03-23)

### Bug Fixes

- **ios:** fix view sizing on iOS ([5e6e451](https://github.com/5-stones/react-native-readium/commit/5e6e451e6c4c75dcf35a11a1b348f8911660247f))

### Features

- **android:** implement a basic ebook reader view for android ([63e3d70](https://github.com/5-stones/react-native-readium/commit/63e3d70016675bbf3b2d2dea1acb47c32824dc7c))
- **example:** react-native upgrade ([74997a2](https://github.com/5-stones/react-native-readium/commit/74997a20d0821dbd80493d5051a45e1ba9cec9b1))

# [1.0.0-alpha.0](https://github.com/5-stones/react-native-readium/compare/47d18e28b8ee9a7e6cb83eb93837fbe6169d9180...v1.0.0-alpha.0) (2022-03-11)

### Features

- **src, ios:** Basic functional implementation of epub reader for iOS ([47d18e2](https://github.com/5-stones/react-native-readium/commit/47d18e28b8ee9a7e6cb83eb93837fbe6169d9180))