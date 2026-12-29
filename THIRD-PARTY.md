# Third-party sources

## GNU GRUB

Upstream project: https://www.gnu.org/software/grub/

GRUB is developed by the GNU GRUB project and its contributors.

The Debian packaging is maintained by the Debian GRUB Maintainers.
Original source packages are retrieved from https://snapshot.debian.org/.

Debian packaging repository: https://salsa.debian.org/grub-team/grub

## Debian Secure Boot signatures

The signed EFI executables originate from Debian GRUB2 2.14-3,
signed through Debian's signing infrastructure.

Synex preserves the original Debian detached signatures and signed
executables. Synex's changes are limited to package metadata.

All four signed EFI executables were verified to be byte-for-byte
identical to those in Debian's grub-efi-amd64-signed 1+2.14+3 package.
See [audit results](docs/audit/README.md).

The corresponding Debian GRUB2 source is available in the GRUB2
release of this repository.

## Licensing

GNU GRUB is licensed under GPL-3.0-or-later.

Synex-authored build scripts and documentation in this repository
are provided under GPL-3.0-or-later.

GNU GRUB, Debian packaging and other third-party materials retain
their original licenses and copyright notices. Consult COPYING and
debian/copyright in the complete source packages for the applicable
terms and individual copyright information.
