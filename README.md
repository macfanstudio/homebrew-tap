# Mac Fan Studio for Homebrew

[Mac Fan Studio](https://macfanstudio.github.io/) shows available fan speeds, temperatures and thermal pressure on Apple silicon Macs running macOS Sonoma 14 or later.

## Install

```sh
brew install --cask macfanstudio/tap/mac-fan-studio
```

Open **Mac Fan Studio** from Applications. The same app includes Free and Pro. Free monitoring needs no administrator access. If you have a Pro key, enter it in **Settings → License**.

Fan control requires a [supported Mac](https://macfanstudio.github.io/#compatibility) and approval for the signed fan service. The app offers updates through Sparkle. You can also select **Check for Updates…** from its menu.

## Uninstall

If a fan session is active, choose **Return to automatic**. If you enabled the fan service, select **Remove fan service** in Settings. To move a Pro activation to another Mac, select **Settings → License → Deactivate this Mac**. Quit the app before uninstalling.

```sh
brew uninstall --cask mac-fan-studio
```

The standard uninstall leaves your local history and preferences in place. The optional Homebrew `--zap` flag removes them. It does not deactivate a Pro license.

[Interactive demo](https://macfanstudio.github.io/#demo) · [Compare Free and Pro](https://macfanstudio.github.io/#editions) · [Support](https://macfanstudio.github.io/#guide)
