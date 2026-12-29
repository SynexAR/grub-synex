# Debian-signed GRUB packaging

Original Debian source: grub-efi-amd64-signed 1+2.14+3.

Synex version: 1+2.14+3~bpo13+synex1.

The original Debian detached signatures are applied to the original Debian
unsigned EFI binaries. No new signature or signing key is generated.

The Build-Depends and Built-Using references to Debian GRUB2 2.14-3
are preserved. Only the runtime dependency on grub2-common and the
Debian changelog are changed.

## Building

Requirements: Bash, curl, patch, dpkg-dev and Docker.

    ./grub-efi-amd64-signed/build.sh

Generate only the Debian source package:

    ./grub-efi-amd64-signed/build.sh --source-only

Use local original source files and Debian binary build inputs:

    SOURCE_DIR=/absolute/path/to/sources \
    BIN_DIR=/absolute/path/to/inputs \
    ./grub-efi-amd64-signed/build.sh

The original Debian packages are verified against the recorded SHA-256
checksums. The binary build takes place in a disposable Docker container,
not on the host system.

The container base image is identified by its digest. APT build-tool
versions may change as Debian unstable evolves.

The original Debian unsigned package must not be replaced with the
Synex-rebuilt unsigned package when attaching Debian signatures.

Build artifacts are stored under work/.
