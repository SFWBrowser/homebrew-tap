# SFW Browser for Homebrew

```sh
brew install --cask sfwbrowser/tap/sfw-browser
```

[SafeForWork Browser](https://sfwbrowser.vercel.app) is a small see-through browser for the corner of your screen. The app
isn't notarized by Apple (that costs $99 a year), so the recipe checks the download against its SHA-256 and then removes
the mark that would make macOS block it. The browser updates itself.

To remove it: `brew uninstall --cask sfw-browser`, with `--zap` to delete its settings and data too.

The recipe is written by [`scripts/packages.js`](https://github.com/SFWBrowser/SFW-Browser/blob/main/scripts/packages.js) for
each release. Please report problems in the [browser's repository](https://github.com/SFWBrowser/SFW-Browser/issues).
