<h1 align="center">Homebrew Tap</h1>

<p align="center">
  Free, open source Mac apps by <a href="https://github.com/filipebatista">Filipe Baptista</a>, installed with <a href="https://brew.sh">Homebrew</a>.
</p>

<p align="center">
  <a href="https://filipebatista.github.io/homebrew-tap/">Website</a> ·
  <a href="#install">Install</a> ·
  <a href="#if-macos-blocks-an-app">If macOS blocks an app</a>
</p>

## Apps

<table>
  <tr>
    <td width="96"><img src="docs/assets/videosmith.svg" width="72" alt=""></td>
    <td>
      <b>Videosmith</b><br>
      Makes videos smaller. Drop in MOV, MP4, M4V, WebM or MKV files and get compact MP4s.<br>
      <a href="https://filipebatista.github.io/videosmith/">Website</a> · <a href="https://github.com/filipebatista/videosmith">Source</a> · needs macOS 12 or later
    </td>
  </tr>
  <tr>
    <td width="96"><img src="docs/assets/decache.svg" width="72" alt=""></td>
    <td>
      <b>Decache</b><br>
      Frees the disk space that Gradle, IDEs, Xcode, emulators and Docker leave behind.<br>
      <a href="https://filipebatista.github.io/decache/">Website</a> · <a href="https://github.com/filipebatista/decache">Source</a> · needs macOS 14 or later
    </td>
  </tr>
</table>

## Install

**Videosmith**, the app and the `videosmith` command:

```sh
brew install --cask filipebatista/tap/videosmith
```

**Decache**, the app and the `decache` command:

```sh
brew install --cask filipebatista/tap/decache
```

Only the `decache` command, without the app:

```sh
brew install --cask filipebatista/tap/decache-cli
```

## Update or remove

```sh
brew update && brew upgrade --cask videosmith
```

```sh
brew uninstall --cask videosmith
```

For Decache, use `decache` or `decache-cli` instead. Add `--zap` when you uninstall to remove an app's settings too.

## If macOS blocks an app

These apps aren't notarized by Apple, so macOS blocks each one the first time:

1. Open the app and close the warning.
2. Go to **System Settings → Privacy & Security**, scroll down to the message about the app and click **Open Anyway**.

If macOS still blocks it, or says the app is damaged, run this in Terminal. It removes the mark macOS puts on downloaded apps, and only affects the app you name:

```sh
xattr -dr com.apple.quarantine /Applications/Videosmith.app
```

## Something wrong?

Report it where it belongs: [Videosmith issues](https://github.com/filipebatista/videosmith/issues) or [Decache issues](https://github.com/filipebatista/decache/issues). The casks here are updated automatically with each release.
