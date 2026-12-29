#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later

set -euo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$HERE")"
MODE="${1:-full}"

case "$MODE" in
    full|--source-only) ;;
    *) echo "Usage: $0 [--source-only]" >&2; exit 1 ;;
esac

mkdir -p "$ROOT/work"
WORK="$(mktemp -d "$ROOT/work/grub2-build.XXXXXX")"

fetch() {
    local filename="$1"
    local hash="$2"

    if [[ -n "${SOURCE_DIR:-}" ]]; then
        cp "$SOURCE_DIR/$filename" "$WORK/$filename"
    else
        curl --fail --location --retry 3 \
            "https://snapshot.debian.org/file/$hash" \
            --output "$WORK/$filename"
    fi
}

fetch grub2_2.14-3.dsc \
    7338840a2954dc338d089f477bfa57d2d6335edd

fetch grub2_2.14.orig.tar.xz \
    b8370fa991f63027764f41d58b90aa8a0871f1e9

fetch grub2_2.14-3.debian.tar.xz \
    c1b21574940fd28f33a11b4fcf8006901455f3c2

cd "$WORK"
sha256sum -c "$HERE/sources.sha256"

dpkg-source -x grub2_2.14-3.dsc source

patch -d source -p1 --batch --forward --fuzz=0 \
    < "$HERE/patches/0001-synex-backport.patch"

VERSION="$(dpkg-parsechangelog -l source/debian/changelog --show-field Version)"
[[ "$VERSION" == "2.14-3~bpo13+synex1" ]]

if [[ "$MODE" == "--source-only" ]]; then
    dpkg-source -b source
else
    cd source
    dpkg-checkbuilddeps

    dpkg-buildpackage -us -uc -F -sa -j"${JOBS:-$(nproc)}" \
        2>&1 | tee "$WORK/build.log"
fi

echo "Build artifacts: $WORK"
