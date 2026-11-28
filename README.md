# txtcv Homebrew tap

Installs the Go CLI from [txtcv/txtcv].

Homebrew builds txtcv from source and installs Go as a build dependency.

## 🍺 Install

```sh
brew install txtcv/tap/txtcv
```

Use `brew update && brew upgrade txtcv/tap/txtcv` for later releases. In a Brewfile, use
`tap "txtcv/tap"` and `brew "txtcv"`.

To follow `main`:

```sh
brew install --HEAD txtcv/tap/txtcv
brew upgrade --fetch-HEAD txtcv/tap/txtcv
```

## 💼 Try it

```sh
mkdir my-cv
cd my-cv
txtcv init
txtcv validate
txtcv serve
```

Open http://localhost:9090 to preview the CV and save a PDF using your browser's Print
dialog. See the [CLI documentation] for more details.

## Maintaining the tap

After publishing a stable GitHub Release, txtcv CI opens a PR in this tap pinning the
tagged source archive and its SHA-256. CI builds and tests the stable and HEAD
installations on Linux and macOS. Merge the formula PR to publish the Homebrew update.
Prereleases are available from GitHub Releases.

[txtcv/txtcv]: https://github.com/txtcv/txtcv
[CLI documentation]: https://github.com/txtcv/txtcv#readme
