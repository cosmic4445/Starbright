# Starbright

A Linux distro built on Debian 13 with KDE Plasma 6, dressed in white and teal.

**What's in it**

- Floating top bar and a centred dock, window blur, magic-lamp minimise and snappier animations
- Starbright light and dark colour schemes, the Sora typeface, and custom app icons layered over Papirus
- Animated boot screen, themed GRUB menu, login wallpaper and a login splash
- Wine preinstalled: double-click any `.exe` to run it
- Flathub enabled in Discover, so there are thousands of apps to install
- A branded installer (Calamares), so you can put it on a real PC

## Build the ISO on GitHub (no Linux needed)

1. Create a new **public** repository on GitHub.
2. Upload everything in this folder, including the `.github` folder. Some systems hide it.
3. Go to the **Actions** tab, choose **Build Starbright ISO**, and click **Run workflow**.
4. When the run turns green (roughly 45–90 minutes), download **starbright-iso** from the run page and unzip it. Inside is `starbright-amd64.hybrid.iso`.

The repository needs to be public because private repositories get very little free artifact storage, and the ISO is about 2.5 GB.

## Build on your own machine

On Linux with Docker:

```sh
sudo ./build-in-docker.sh
```

On Debian 13 directly:

```sh
sudo apt install live-build
sudo ./build.sh
```

## Try it

In a virtual machine (VirtualBox, VMware or GNOME Boxes), choose Debian 64-bit, give it 4 GB of RAM, 2 or more CPUs and a 25 GB disk, turn on 3D acceleration, and boot the ISO. To try it on real hardware, write the ISO to a USB stick with Ventoy or balenaEtcher.

The live session logs in by itself. If it ever asks, the user is `starbright` and the password is `live`. To install, click **Install Starbright** in the dock.

## Make it yours

Everything that ends up on the system lives in `config/includes.chroot`, laid out exactly as it will be on disk.

| Change | Where |
| --- | --- |
| Colours | `usr/share/color-schemes/` |
| Top bar, dock and desktop widgets | `usr/share/plasma/look-and-feel/org.starbright.desktop/contents/layouts/` |
| Login splash | `usr/share/plasma/look-and-feel/org.starbright.desktop/contents/splash/Splash.qml` |
| Wallpapers | `usr/share/wallpapers/Starbright/` |
| App icons | `usr/share/icons/Starbright/apps/scalable/` |
| Boot animation | `usr/share/plymouth/themes/starbright/` |
| GRUB menu | `boot/grub/themes/starbright/` |
| Terminal look | `usr/share/konsole/` |
| Animation speed, blur, effects | `etc/xdg/kdeglobals`, `etc/xdg/kwinrc` |

Apps to install are listed in `config/package-lists/starbright.list.chroot`. Anything that has to run during the build goes in `config/hooks/normal/9000-starbright.hook.chroot`. The live ISO boot screen comes from `assets/boot/`.

## Good to know

- Updates come straight from Debian, so the system stays secure and current.
- Secure Boot works, because Starbright keeps Debian's signed boot chain.
- Sora is licensed under the SIL Open Font License (see `OFL.txt` next to the font).
