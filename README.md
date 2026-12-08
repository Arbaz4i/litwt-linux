# Ubuntu desktop ISO starter (Cubic)

This starter kit adds an XFCE desktop and a small set of desktop tools to an
Ubuntu ISO using Cubic. It is intended to be run inside Cubic's chroot
terminal; it does not build or write an ISO by itself.

## Files

- `packages.txt` — packages to install; edit this to customize the software.
- `install-custom-packages.sh` — installs the listed packages in the chroot.

## Build

1. Install and open Cubic, then select an Ubuntu ISO as the project source.
2. In Cubic's **Terminal** page, copy these two files into the same directory
   inside the chroot. For example, create `/tmp/custom-iso` and place both
   files there.
3. Run:

   ```bash
   cd /tmp/custom-iso
   bash install-custom-packages.sh
   ```

4. Continue through Cubic's pages to generate the customized ISO.
5. Test the ISO in a virtual machine before installing it on hardware.

The script installs packages only. It does not remove Ubuntu's existing
desktop, change the default display manager, add a user account, or apply a
custom wallpaper/theme. Make those choices in Cubic or add the relevant
configuration after testing the base ISO.
