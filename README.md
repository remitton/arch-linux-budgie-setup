# VeltOS-inspired Arch Linux

This repository is a starting point for a modern, VeltOS-inspired Arch desktop. It combines a maintained Budgie application set with an Archiso build script. It is not an official VeltOS project, a custom pacman repository, or a finished graphical installer.

## Install on an existing Arch system

Install the maintained packages from the official Arch repositories:

```sh
sudo pacman -Syu --needed \
  xorg lightdm lightdm-gtk-greeter budgie-desktop \
  nautilus gnome-terminal gnome-calculator \
  libreoffice-fresh cheese mousepad papirus-icon-theme mpv
sudo systemctl enable lightdm.service
```

Reboot to start the graphical login. Budgie uses some GNOME components; do not remove dependencies simply because they have GNOME in their name.

Vivaldi is distributed separately through the AUR, not the official repositories. Build it with an AUR helper such as `yay` after installing `git` and `base-devel`. The AUR packages and older Numix/Paper themes are intentionally not included in the ISO package list.

## Build a bootable ISO

The build uses Archiso's official `releng` profile as its base, preserving the standard Arch live environment and `archinstall`, then adds the desktop/application packages in [`iso/packages.x86_64`](iso/packages.x86_64). This first build is a bootable Arch live ISO with the Budgie packages installed; it does **not** yet automatically start a Budgie live session or provide a graphical installer. `archinstall` is the included installer and is text-based.

Build on an up-to-date Arch Linux machine (or Arch VM):

```sh
sudo pacman -Syu --needed archiso
git clone https://github.com/remitton/arch-linux-budgie-setup.git
cd arch-linux-budgie-setup
sudo ./iso/build.sh
```

The ISO is written to `out/`. Test it in a virtual machine before trying it on physical hardware. Building requires a working Archiso environment and an internet connection; this repository does not store ISO images.

## Next steps toward a VeltOS-style installer

The package selection is only the first layer. A complete desktop live ISO needs live-user/session configuration and a graphical installer such as Calamares, including distribution-specific installer settings. A true VeltOS recreation also needs research into VeltOS's original apps, defaults, and visual design; this project currently provides a modern Budgie-based starting point rather than claiming an exact recreation.

Vivaldi and other AUR packages cannot be added to the Archiso package list directly. They need to be built and safely integrated separately before they can be installed into the ISO.
