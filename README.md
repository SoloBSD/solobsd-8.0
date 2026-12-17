# SoloBSD 8.0 — Community Edition

![SoloBSD 8.0 — OpenBSD 8.0 amd64 i3 Desktop](solobsd-8.0-banner.png)

**Architecture:** amd64  
**Base system:** OpenBSD 8.0  
**Desktop:** i3  
**Release:** Release Candidate 1 (RC1)

SoloBSD is an independent community distribution based on OpenBSD. It revisits the original SoloBSD concept from 2016, combining the 
OpenBSD operating system with a lightweight i3 desktop environment and a curated selection of applications.

SoloBSD is not an official OpenBSD project or release. OpenBSD is the upstream operating system on which this distribution is based.

## Features

- OpenBSD 8.0 amd64 base system.
- i3 window manager.
- i3status status bar.
- Rofi application launcher.
- Picom compositor.
- Dunst notifications.
- Firefox web browser.
- HexChat IRC client.
- Feh wallpaper utility.
- Scrot screenshot utility.
- Curated fonts and desktop defaults.
- Custom SoloBSD wallpaper and configuration.

## Installation image

The SoloBSD installation image is based on the official OpenBSD 8.0 installer image and includes the SoloBSD `site80.tgz` 
customization set.

The image contains the OpenBSD base installation sets and SoloBSD configuration files required for installation.

**Internet access is required during first boot** to download and install the additional packages listed in the SoloBSD package 
selection.

### Installation overview

1. Download the SoloBSD amd64 installation image.
2. Write the image to a USB drive.
3. Boot the target computer from the USB drive.
4. Follow the OpenBSD installation procedure.
5. Select the SoloBSD `site80.tgz` installation set when prompted.
6. Complete the installation and reboot.
7. Connect to the internet and allow the SoloBSD first-boot process to install the selected packages.

The first-boot package installation is handled by `/usr/local/sbin/solobsd-firstboot`. Its log is available at:

`/var/log/solobsd-firstboot.log`

If package installation fails, check the log and retry the failed packages manually.

## Download

Release files are published at:

https://gopher.solobsd.org/solobsd/8.0/amd64/

The release directory contains the installation image and supporting files.

## Build information

SoloBSD uses OpenBSD's `site80.tgz` mechanism to apply its custom configuration during installation.

The project build process preserves the original downloaded OpenBSD installer image and works on a separate copy when assembling the 
customized installer.

Project structure:

```text
solobsd-8.0/
├── build/
├── download/
├── release/
├── site/
└── README.md
```

## Upstream project

SoloBSD is built on [OpenBSD](https://www.openbsd.org/).

Please consult the official OpenBSD documentation for information about the operating system, installation, security, and supported 
hardware.

## Project status

This is an initial community release candidate. Hardware compatibility, installation behavior, and package availability may vary.

Bug reports and suggestions are welcome.

---

**SoloBSD 8.0 Community Edition**  
An independent community project based on OpenBSD.
