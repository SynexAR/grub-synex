# GRUB2 backport

Original Debian source: grub2 2.14-3.

Synex version: 2.14-3~bpo13+synex1.

## Build environment

Debian 13 (Trixie), amd64.

Install the original Debian build dependencies as declared in
debian/control. No changes to the build dependencies were necessary
for the audited reconstruction.

The build script requires Bash, curl, patch, dpkg-dev and the Debian
package build tools. It checks the build dependencies before compiling.

## Build from Debian Snapshot

From the repository root:

    ./grub2/build.sh

Generate only the source package:

    ./grub2/build.sh --source-only

## Build using local source files

Download the original Debian source files from GitHub Releases:

    SOURCE_DIR=/absolute/path/to/sources ./grub2/build.sh

The script verifies the original files against sources.sha256,
applies the Synex packaging patch and creates a fresh build directory.

Build artifacts are stored under work/.

JOBS can be set to override the default compilation parallelism.

Do not install the resulting binaries on the build host automatically.
