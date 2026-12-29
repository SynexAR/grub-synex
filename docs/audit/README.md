# Backport reconstruction audit

Date: 2026-12-29

## Scope

Ten amd64 binary packages published by Synex were downloaded from the
Synex APT repository and compared with reconstructed packages.

## Results

- Nine of ten binary packages are byte-for-byte identical.
- grub2-common differs in three generated GNU Info documentation files.
- All executable code and GRUB modules match the published packages.
- All four EFI signed executables match both Debian and Synex originals.
- Package control files, maintainer scripts and file lists match.

The GNU Info differences result from the manual generation date and
the associated index offsets.

## Source authentication

The Debian grub2 2.14-3 source package was verified using dscverify
and the Debian keyring version 2026.06.27.

The individual OpenPGP signature of the grub-efi-amd64-signed source
package could not be verified with the available keyrings. The complete
source package was independently retrieved through the authenticated
Debian Snapshot APT archive dated 20260625T000000Z. Both copies
matched byte for byte.

## Source comparison

Comparison of the reconstructed source packages with the original
Debian sources identified only the following changes:

- grub2: debian/changelog.
- grub-efi-amd64-signed: debian/changelog and debian/control.

These are reconstructed corresponding sources, not recovered copies
of the original October 2026 build directories.

No production packages were replaced during this audit.

## Evidence

- synex-original-debs.sha256
- synex-rebuilt-debs.sha256
- debian-efi.sha256
- synex-efi.sha256
- rebuilt-efi.sha256
