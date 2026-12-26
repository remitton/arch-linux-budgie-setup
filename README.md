# Arch Linux Budgie Setup

A reproducible starting point for setting up an Arch Linux desktop with Budgie, common desktop applications, and Numix/Paper theming. This repository currently contains setup documentation; it is **not yet a pacman binary repository**.

## Install the desktop and applications

Update the system and install packages available from your enabled official repositories:

```sh
sudo pacman -Syu --needed \
  xorg lightdm lightdm-gtk-greeter budgie-desktop \
  nautilus gnome-terminal gnome-calculator totem \
  libreoffice-fresh cheese mousepad numix-gtk-theme
```

Enable LightDM so it starts at boot:

```sh
sudo systemctl enable lightdm.service
```

Reboot to start the graphical login. If pacman reports that a package is unavailable, check that your mirror list and enabled repositories are current; some packages may instead be AUR packages.

## Install AUR packages

Install the tools needed to build AUR packages, then build `yay` as a regular user (do not run `makepkg` as root):

```sh
sudo pacman -S --needed git base-devel
 git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
cd ..
```

`git clone https://archlinux.org` is not the correct way to obtain `yay`; clone its AUR package repository as shown above. The `yay` build directory can be removed manually after installation if desired.

Install Vivaldi and the AUR theme packages:

```sh
yay -S vivaldi numix-circle-icon-theme-git numix-icon-theme-git \
  paper-gtk-theme-git paper-icon-theme-git
```

If building `paper-gtk-theme-git` fails because `automake` is missing, install it and retry:

```sh
sudo pacman -S --needed automake
yay -S paper-gtk-theme-git
```

## Icons

If `paper-icon-theme-git` is missing icons in newer GTK applications, try the actively maintained Papirus theme from the official repositories:

```sh
sudo pacman -S --needed papirus-icon-theme
```

## Future: custom pacman repository

The goal is to explore integrating a custom package repository with an Arch-based distribution. This GitHub repository is only the project source/documentation so far. A usable pacman repository will also need package build recipes, built package archives, a generated repository database, package-signing keys and signatures, and a stable place to publish those files. Clients then need a repository section in `/etc/pacman.conf` and the appropriate signing-key trust configuration. Do not add a pacman repository entry for this GitHub source repository as-is.

The package list above installs existing Arch/AUR packages; it does not repackage or redistribute them. The custom repository design and publishing workflow can be added as a separate next step once the target Arch-based distribution and hosting approach are chosen.
