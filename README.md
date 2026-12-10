# EZMock CLI Homebrew tap

EZMock CLI prepares mock HTTP fixtures for Android, iOS, Kotlin Multiplatform, and Flutter apps. Create a starter pack, generate a response for an endpoint, or validate your existing `routes.json` and fixtures offline. Your app's EZMock SDK serves the resulting responses over local HTTP.

[CLI guide](https://ezmock.io/cli) · [npm package](https://www.npmjs.com/package/@ezmock/ezmock) · [SDK guides](https://ezmock.io/sdks)

## Install with npm

With Node.js 22 or newer, install on macOS, Linux, or Windows:

```sh
npm install -g @ezmock/ezmock
ezmock --version
ezmock --help
```

npm selects the native executable for your operating system and Node.js
architecture. Run `npm install -g @ezmock/ezmock@latest` to upgrade, or
`npm uninstall -g @ezmock/ezmock` to remove it.

## Install with Homebrew on macOS

With [Homebrew](https://brew.sh/) installed, run:

```sh
brew install ezmock/tap/ezmock
ezmock --version
ezmock --help
```

Homebrew selects the Intel or Apple Silicon archive and verifies the SHA-256
checksum pinned in [the formula](Formula/ezmock.rb). To upgrade, run
`brew update` followed by `brew upgrade ezmock/tap/ezmock`. To remove the CLI,
run `brew uninstall ezmock/tap/ezmock`.

## Original 1.0.0 downloads

The [original 1.0.0 release](https://github.com/ezmock/homebrew-tap/releases/tag/v1.0.0)
retains the archived platform downloads and their SHA-256 checksums.

## Prepare your first fixtures

Run `ezmock` from your project root to choose a platform and find any existing fixture packs. From another directory, enter the project path when prompted or run `ezmock --path "/path/to/your/project"`.

| Command | What it does |
| --- | --- |
| `ezmock init` or `ezmock -i` | Create a starter manifest and a sample JSON response. |
| `ezmock generate` or `ezmock -g` | Preview a fixture for a chosen method and route. Add `--write` to write the files in direct mode. |
| `ezmock check` or `ezmock -c` | Validate a fixture pack and return a failing exit code if issues are found. |
| `ezmock -h` | Open the manual with command options and examples. |
| `ezmock -v` | Show the installed CLI version and bundled specification version. |

Try these in an empty directory:

```sh
ezmock init --platform flutter --output starter
ezmock check starter
ezmock generate --method GET --route /v1/health --output generated --write
ezmock check generated
```

In the guided session, a generated route or method can be added to an existing pack while preserving its fixtures. You can also create a separate comparison pack beside it. When the fixtures are ready, bundle them following your SDK's guide. Kotlin Multiplatform apps use the SDK in each native host. [Android](https://ezmock.io/sdks/android) · [iOS](https://ezmock.io/sdks/ios) · [Flutter](https://ezmock.io/sdks/flutter)

## About this repository

The EZMock Team publishes the Homebrew formula and its macOS archives here.
The main distribution channel is [npm](https://www.npmjs.com/package/@ezmock/ezmock).
GitHub’s automatically generated **Source code** ZIP and tarball contain the
files for this tap, including the formula and this README.

For help, include your OS, architecture, CLI version, and the command you ran. Use synthetic examples when sharing fixtures. [Get support](https://ezmock.io/contact?topic=support) · [Report a security issue privately](https://ezmock.io/contact?topic=security)
