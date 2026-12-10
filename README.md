# EZMock CLI downloads

EZMock CLI prepares mock HTTP fixtures for Android, iOS, Kotlin Multiplatform, and Flutter apps. Create a starter pack, generate a response for an endpoint, or validate your existing `routes.json` and fixtures offline. Your app's EZMock SDK serves the resulting responses over local HTTP.

[CLI guide](https://ezmock.io/cli) · [Latest stable downloads](https://github.com/ezmock/homebrew-tap/releases/latest) · [All releases](https://github.com/ezmock/homebrew-tap/releases) · [SDK guides](https://ezmock.io/sdks)

## Choose a download

Choose the OS and processor of the computer where you run the CLI. Every download supports all four project layouts.

| Computer | Install from | Architectures |
| --- | --- | --- |
| macOS | Homebrew or `.tar.gz` | Apple Silicon (`arm64`) and Intel (`amd64`) |
| Debian or Ubuntu | Local `.deb` package | `amd64` and `arm64` |
| Other Linux distributions | `.tar.gz` | `amd64` and `arm64` |
| Windows | Portable `.zip` | x64 (`amd64`) and ARM64 (`arm64`) |

On macOS or Linux, run `uname -m`. Choose `amd64` for `x86_64` and `arm64` for `arm64` or `aarch64`. On Debian or Ubuntu, use `dpkg --print-architecture` for the package architecture. On Windows, check **Settings → System → About → System type**.

The commands below use 1.0.0 filenames as examples. Use the filename for the version and architecture you downloaded.

## macOS

With [Homebrew](https://brew.sh/) installed, run:

```sh
brew install ezmock/tap/ezmock
ezmock -v
ezmock -h
```

Homebrew selects the archive for your Mac and verifies the SHA-256 checksum pinned in [the formula](Formula/ezmock.rb). Run `brew update` followed by `brew upgrade ezmock/tap/ezmock` to upgrade. Use `brew uninstall ezmock/tap/ezmock` to remove it.

You can also download the `darwin` archive from the latest release, verify it, and use the manual archive instructions below.

## Debian and Ubuntu

Download the matching `.deb` and `SHA256SUMS` from the [same release](https://github.com/ezmock/homebrew-tap/releases/latest). From the download directory, verify the file and then install it:

```sh
grep -F '  ezmock_1.0.0_amd64.deb' SHA256SUMS | sha256sum --check
sudo apt install ./ezmock_1.0.0_amd64.deb
ezmock -v
ezmock -h
```

Run the install command after the checksum reports `OK`. This distribution uses local package files, so setup requires no APT source or signing key. Upgrade by downloading, verifying, and installing the newer `.deb`. Remove it with `sudo apt remove ezmock`.

## Manual archive install on macOS or Linux

Download the appropriate `darwin` or `linux` archive and `SHA256SUMS` from the same release. Calculate the checksum and compare it with the line for that filename before extracting. This example installs the Linux x64 binary in your user directory:

```sh
shasum -a 256 ezmock-v1.0.0-linux-amd64.tar.gz
grep -F '  ezmock-v1.0.0-linux-amd64.tar.gz' SHA256SUMS
```

If your system provides `sha256sum`, you can use that in place of `shasum -a 256`. Once the hashes match, extract into a fresh directory and install the binary:

```sh
archive=ezmock-v1.0.0-linux-amd64.tar.gz
extract_dir=$(mktemp -d)
tar -xzf "$archive" -C "$extract_dir"
mkdir -p "$HOME/.local/bin"
install -m 0755 "$extract_dir/ezmock" "$HOME/.local/bin/ezmock"
"$HOME/.local/bin/ezmock" -v
```

Add `$HOME/.local/bin` to your shell's `PATH` to run `ezmock` from any directory. The extracted folder also contains `install.md` and third-party notices. To upgrade, verify and install the newer binary in the same location. To uninstall, remove only that installed `ezmock` file.

## Windows

Download the x64 or ARM64 ZIP and `SHA256SUMS` from the [same release](https://github.com/ezmock/homebrew-tap/releases/latest). Open PowerShell in the download directory and compare the hash with the matching line:

```powershell
$zip = 'ezmock-v1.0.0-windows-amd64.zip'
Get-FileHash -Algorithm SHA256 $zip
Select-String -Path .\SHA256SUMS -SimpleMatch "  $zip"
```

Once the hashes match, extract the ZIP to a new folder and run:

```powershell
Expand-Archive -Path $zip -DestinationPath .\ezmock-cli
Set-Location .\ezmock-cli
.\ezmock.exe -v
.\ezmock.exe -h
```

Add the directory containing `ezmock.exe` to your user `Path` and reopen PowerShell to run `ezmock` anywhere. To upgrade, replace the installed executable with the one from a newer verified ZIP. To uninstall, remove the executable and its dedicated `Path` entry if you added one. Windows distribution currently uses the portable ZIP. WinGet catalog submission is deferred.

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

The EZMock Team publishes the Homebrew formula and immutable stable release assets here. The [CLI website](https://ezmock.io/cli) reads its version and download links from these releases. GitHub's automatically generated **Source code** ZIP and tarball contain the tap repository files. Use the named platform assets to install the CLI.

For help, include your OS, architecture, CLI version, and the command you ran. Use synthetic examples when sharing fixtures. [Get support](https://ezmock.io/contact?topic=support) · [Report a security issue privately](https://ezmock.io/contact?topic=security)
