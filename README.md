# nagasrinath's Gentoo overlay

Ebuilds for software by nagasrinath.

| Package | Description |
|---|---|
| [app-portage/emberge](https://github.com/nagasrinath/emberge) | Terminal interface for Portage that shows what will compile before you emerge |
| [app-shells/diethist](https://github.com/nagasrinath/diethist) | SQLite-backed shell history with fuzzy Ctrl-R search, for bash, fish and zsh |
| [media-sound/apple-music-rust-bin](https://github.com/cheditx/apple-music-rust) | Lossless desktop player for an Apple Music subscription, written in Rust (prebuilt) |
| [x11-terms/monstar-bin](https://github.com/rockorager/monstar) | CPU-rendered Wayland terminal based on libghostty (prebuilt) |
| [x11-themes/darkly](https://github.com/Bali10050/Darkly) | Modern Qt application style and KWin decoration (Qt6/KF6) |

## Use it

```sh
sudo eselect repository add nagasrinath git https://github.com/nagasrinath/gentoo-overlay.git
sudo emaint sync -r nagasrinath
echo "*/*::nagasrinath ~amd64" | sudo tee /etc/portage/package.accept_keywords/nagasrinath
sudo emerge -av app-portage/emberge app-shells/diethist x11-themes/darkly
```

For emberge's latest commit instead of the release, accept `**` for it and
install `=app-portage/emberge-9999`.

To remove the overlay: `sudo eselect repository remove nagasrinath`.

## License

The ebuilds are under the GNU General Public License v2, as in Gentoo.
