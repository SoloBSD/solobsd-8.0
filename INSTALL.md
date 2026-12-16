# SoloBSD 8.0 — Installation Guide

SoloBSD 8.0 is an independent community distribution based on OpenBSD 8.0 amd64. It provides an i3 desktop environment with a curated
collection of applications and customized desktop defaults.

## 1. Requirements

Before starting, make sure you have:

- A 64-bit amd64 computer.
- A USB drive with at least 2 GB of capacity.
- The SoloBSD 8.0 installation image.
- An internet connection for installing desktop packages during the first boot.
- A backup of any important data on the target computer.

**Warning:** Writing the image to a USB drive will erase all existing data on that drive.

## 2. Download the image

Download the following file from the SoloBSD 8.0 release directory:

`solobsd-8.0-amd64-offline.img`

Verify its SHA256 checksum against the value published in the release's SoloBSD checksum file before using it.

## 3. Create the bootable USB drive

### From Linux

Identify your USB device:

```sh
lsblk
```

Make absolutely sure you have identified the correct device. In the example below, `/dev/sdX` represents the entire USB drive, not a
partition.

Unmount any mounted partitions on the USB drive, then write the image:

```sh
sudo umount /dev/sdX*
sudo dd if=solobsd-8.0-amd64-offline.img \
    of=/dev/sdX bs=4M status=progress conv=fsync
```

Replace `/dev/sdX` with the correct device.

When the operation finishes, safely eject the USB drive.

### From OpenBSD

Identify the USB device:

```sh
dmesg | tail
```

Unmount any mounted filesystems on the USB drive, then write the image:

```sh
doas dd if=solobsd-8.0-amd64-offline.img \
    of=/dev/rsdXc bs=1m
```

Replace `sdX` with the correct device name. Use the raw device (`/dev/rsdXc`) for the whole USB drive.

Wait for the command to finish before removing the device.

## 4. Install SoloBSD

1. Insert the USB drive into the target computer.
2. Boot from the USB drive using the computer's firmware boot menu.
3. When the OpenBSD installer starts, follow the standard installation prompts.
4. Select the target disk and configure its partitions as appropriate.
5. Configure the system hostname, network settings, root password, and user account.
6. When prompted for installation sets, use the sets available on the installation image.
7. Make sure the `site80.tgz` installation set is selected.
8. Complete the installation and reboot when prompted.
9. Remove the USB drive when the system is ready to boot from its installed disk.

The SoloBSD custom installation set applies the desktop configuration and first-boot setup.

## 5. First boot and package installation

During the first boot, SoloBSD runs its first-boot script through OpenBSD's `/etc/rc.firsttime` mechanism.

The script installs the packages listed in:

`/etc/solobsd-packages`

This includes the i3 desktop environment, i3status, Rofi, Picom, Firefox, and selected fonts and utilities.

**An internet connection is required for this step.** The installation image contains the OpenBSD installation sets and SoloBSD
customization set, but desktop packages are downloaded from the configured OpenBSD package mirror.

The first-boot process writes its output to:

`/var/log/solobsd-firstboot.log`

If package installation fails, check the log:

```sh
doas less /var/log/solobsd-firstboot.log
```

You can retry the package installation after fixing the network or package mirror configuration:

```sh
doas /usr/local/sbin/solobsd-firstboot
```

Once package installation completes successfully, the script enables `xenodm`.

## 6. Start the desktop

After the first-boot setup has completed, reboot if necessary:

```sh
doas reboot
```

At the graphical login screen, sign in using your regular user account.

The default SoloBSD desktop uses:

- **Window manager:** i3
- **Status bar:** i3status
- **Application launcher:** Rofi
- **Compositor:** Picom
- **Notifications:** Dunst
- **Wallpaper utility:** Feh

The desktop configuration files are installed under the user's home directory.

## 7. Troubleshooting

### No network connection

Check the network interface and configure networking before retrying package installation.

Verify that `/etc/installurl` contains a valid OpenBSD mirror URL:

```sh
cat /etc/installurl
```

### Packages were not installed

Review the first-boot log:

```sh
doas less /var/log/solobsd-firstboot.log
```

After correcting the underlying issue, rerun:

```sh
doas /usr/local/sbin/solobsd-firstboot
```

### Desktop does not start

Check that the required packages are installed and that the user's `.xsession` file exists:

```sh
ls -l ~/.xsession
```

You can also inspect the system logs for X or xenodm errors.

## 8. Upstream project

SoloBSD is an independent community distribution based on OpenBSD. It is not an official OpenBSD release or product.

For information about OpenBSD, visit:

https://www.openbsd.org/

For SoloBSD project updates and downloads, visit:

https://gopher.solobsd.org/
