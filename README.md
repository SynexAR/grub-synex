# GRUB for Synex

Debian GRUB backport packaging for Synex 13 (Trixie), amd64.

This repository is not a GRUB fork. It maintains the packaging changes,
build scripts and verification records for the GRUB packages distributed
by Synex.

## Published versions

| Source package | Debian version | Synex version |
|---|---|---|
| grub2 | 2.14-3 | 2.14-3~bpo13+synex1 |
| grub-efi-amd64-signed | 1+2.14+3 | 1+2.14+3~bpo13+synex1 |

## Packaging changes

- GRUB2: backport version and distribution in the Debian changelog.
- GRUB signed: backport changelog and dependency on the Synex GRUB2 version.

The reconstructed source packages contain no Synex-specific modifications
to upstream GRUB code or Debian's existing GRUB patches.

The EFI executables distributed by Synex retain Debian's original Secure Boot
signatures. Synex does not sign these executables.

## Source availability

Complete Debian source packages, including the original Debian sources
and the reconstructed Synex packaging, are published in
[GitHub Releases](https://github.com/SynexAR/grub-synex/releases).

Each release provides a downloadable archive containing the complete Debian source packages and SHA-256 checksums, preserving their original filenames. Extract the archive before using the source files.

## Building

- [GRUB2 backport](grub2/README.md)
- [Debian-signed GRUB packaging](grub-efi-amd64-signed/README.md)

## Verification

The December 2026 reconstruction reproduced nine of the ten published
Synex packages byte for byte. The remaining package, `grub2-common`,
differs only in three generated GNU Info documentation files.

See [audit results](docs/audit/README.md) and
[third-party origins and licensing](THIRD-PARTY.md).
