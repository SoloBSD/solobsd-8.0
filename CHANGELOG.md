# SoloBSD 8.0 — Changelog

All notable changes to SoloBSD are documented in this file.

## [8.0] — 2026-12-16

### Overview

The first modernized SoloBSD release, based on OpenBSD 8.0 amd64. This release revisits the original SoloBSD concept and provides a
customized installation image with an i3-based desktop environment.

### Added

- Bootable amd64 installation image containing the OpenBSD installation sets.
- Integrated SoloBSD `site80.tgz` installation set.
- Automated desktop configuration through OpenBSD's site installation mechanism.
- First-boot package installation script.
- Curated desktop package selection.
- i3 window manager configuration.
- i3status status bar configuration.
- Rofi application launcher configuration.
- Picom compositor configuration.
- Dunst notification daemon.
- Default SoloBSD wallpaper.
- Customized X session configuration.
- First-boot installation log at `/var/log/solobsd-firstboot.log`.

### Desktop packages

The default package selection includes:

- Firefox
- HexChat
- Git
- i3
- i3status
- Rofi
- Picom
- Dunst
- Scrot
- Feh
- Noto Fonts
- Powerline Fonts
- Roboto Fonts
- Ubuntu Fonts

### Installation

- Expanded installation image with the OpenBSD installation sets and SoloBSD customization set included.
- Automated first-boot installation of desktop packages.
- Automatic enabling of `xenodm` after successful package installation.

### Testing

- Installation tested in VirtualBox.
- First-boot package installation tested.
- Desktop configuration tested.
- Xconsole disabled during graphical login.

### Known requirements

- Internet connectivity is required during first boot to download desktop packages.
- The release targets amd64 systems.
- The installation image is intended for USB installation.

### Upstream

SoloBSD 8.0 is an independent community distribution based on OpenBSD 8.0. OpenBSD remains the upstream operating system and is not
affiliated with or responsible for the SoloBSD project.
