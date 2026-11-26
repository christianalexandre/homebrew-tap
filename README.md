# App Monitor's Homebrew tap and Scoop bucket

Written by [App Monitor](https://github.com/christianalexandre/app-monitor)'s publish workflow on each
release; edits here are overwritten. Current version: `1.0.0`.

macOS (Apple silicon):

```sh
brew install --cask christianalexandre/tap/app-monitor
```

Windows:

```powershell
scoop bucket add christianalexandre https://github.com/christianalexandre/homebrew-tap
scoop install christianalexandre/app-monitor
```

The app is not signed by Apple or Microsoft; the first launch asks once
([desktop guide](https://github.com/christianalexandre/app-monitor/blob/main/docs/guide/desktop.md)).
