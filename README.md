# react-native-readium

[![NPM version](https://img.shields.io/npm/v/react-native-readium.svg?color=success&label=npm%20package&logo=npm)](https://www.npmjs.com/package/react-native-readium)
[![Commitizen friendly](https://img.shields.io/badge/commitizen-friendly-brightgreen.svg)](http://commitizen.github.io/cz-cli/)
![PRs welcome!](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)
![This project is released under the MIT license](https://img.shields.io/badge/license-MIT-blue.svg)

---

## Have a bug or feature you care about?

We :heart: open source. We work on the things that are important to us when we're able to work
on them. Have an issue you care about?

- [Dive into the code!](CONTRIBUTING.md)
- [Sponsor your issue](#sponsor-the-library)

---

## Overview

An ebook reader for React Native, built on the [Readium](https://readium.org/) toolkits, on iOS,
Android and web.

**[Read the documentation](https://5-stones.github.io/react-native-readium/)**

- Render EPUB 2, EPUB 3 and PDF publications in a `ReadiumView`.
- Track the reading position, and jump to any location, chapter or bookmark.
- Read the table of contents, positions and metadata.
- Control the reader: themes (light, dark, sepia), font size, margins and more.
- Highlights and notes, with custom text-selection actions.
- Full-text search.
- DRM: [Readium LCP](https://www.edrlab.org/readium-lcp/) through a companion package.

| Dark Mode                                          | Light Mode                                           |
| -------------------------------------------------- | ---------------------------------------------------- |
| ![Dark Mode](./docs/static/img/demo-dark-mode.gif) | ![Light Mode](./docs/static/img/demo-light-mode.gif) |

## Quick start

```sh
yarn add react-native-readium react-native-nitro-modules
```

| Platform | Requirements                                                                                                             |
| -------- | ------------------------------------------------------------------------------------------------------------------------ |
| iOS      | iOS 15.1+, Xcode 16.4+. Add Readium's spec repo and the `readium_pods` / `readium_post_install` helpers to your Podfile. |
| Android  | `compileSdkVersion` 37+, Android Gradle Plugin 9.1+, JDK 17, Kotlin 2.3.20+.                                             |
| Web      | `file.url` points to the `manifest.json` of an unpacked EPUB served over HTTP.                                           |

Requires React Native 0.87 or later and `react-native-nitro-modules` 0.37.2 or later.

See [Installation](https://5-stones.github.io/react-native-readium/docs/getting-started/installation) for the
full setup on each platform.

```tsx
import { ReadiumView } from 'react-native-readium';

export function Reader({ path }: { path: string }) {
  return (
    <ReadiumView
      file={{ url: path }} // a local EPUB or PDF on native
      onLocationChange={(locator) => console.log(locator)}
      onPublicationReady={({ metadata, tableOfContents }) =>
        console.log(metadata.title, tableOfContents)
      }
    />
  );
}
```

The [documentation](https://5-stones.github.io/react-native-readium/) covers preferences, highlights,
search, LCP and the full API.

## Packages

| Package                                                           | Description                                                                                                           |
| ----------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| [`react-native-readium`](./packages/react-native-readium)         | The reader: EPUB and PDF on iOS, Android and web.                                                                     |
| [`react-native-readium-lcp`](./packages/react-native-readium-lcp) | [Readium LCP](https://www.edrlab.org/readium-lcp/) DRM for iOS and Android, as a companion to `react-native-readium`. |

## Supported formats

| Format | Support            | Notes                                       |
| ------ | ------------------ | ------------------------------------------- |
| EPUB 2 | :white_check_mark: |                                             |
| EPUB 3 | :white_check_mark: |                                             |
| PDF    | :white_check_mark: | Scrolling, or paginated on iOS and Android. |
| CBZ    | :x:                | On the roadmap.                             |

For LCP-protected publications, add
[`react-native-readium-lcp`](./packages/react-native-readium-lcp).

## Example apps

| App                                            | Description                             |
| ---------------------------------------------- | --------------------------------------- |
| [`apps/example-native`](./apps/example-native) | iOS and Android example, including LCP. |
| [`apps/example-nextjs`](./apps/example-nextjs) | Web example.                            |
| [`apps/common-app`](./apps/common-app)         | UI shared by both examples.             |

## Development

```sh
yarn                # install all workspaces
yarn typescript     # type-check every package
yarn test           # run every package's tests
yarn lint
yarn nitrogen       # regenerate Nitro bindings after editing a *.nitro.ts spec
yarn example ios    # or: yarn example android
yarn docs           # run the documentation site locally
```

## Release

Each package releases on its own, from its own directory:

```sh
cd packages/react-native-readium   # or packages/react-native-readium-lcp
yarn release                       # or: yarn release minor / major / 5.3.0
yarn release --preRelease=rc       # the next release candidate, tagged `rc` on npm
```

That runs [release-it](https://github.com/release-it/release-it), which:

1. works out the next version from the commits since the last tag, and writes `CHANGELOG.md`
   from them — so a release is only as good as the commit messages, which follow
   [conventional commits](https://www.conventionalcommits.org);
2. snapshots the documentation for a new major or minor, via the `after:bump` hook
   (`docs/scripts/cut-docs-version.js`) — `X.Y.0` becomes docs version `X.Y`, and the snapshot is
   staged so it lands in the release commit. Patches and prereleases don't cut one;
3. publishes to npm, pausing for you to approve it in the browser if your account uses two-factor
   authentication, then commits as `chore: release X.Y.Z`, tags it and pushes. It does not create
   a GitHub release; the tag is the record.

Nothing else needs doing by hand: the package's `prepare` script builds `lib/` before publishing,
and the tag is what the docs site builds from.

## Contributing

See the [contributing guide](CONTRIBUTING.md) for the development workflow.

## Sponsor the library

We work on what matters to us when we can. If you'd like to sponsor a feature, a fix, or the
library in general, open an issue and we'll talk.

## License

MIT
