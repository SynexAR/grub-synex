#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later

set -euo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$HERE")"
MODE="${1:-full}"
VERSION="1+2.14+3~bpo13+synex1"
IMAGE="debian@sha256:519babd7eb8bea95d110bfcd2c322c1a4ddb453dcba0aec454073917eec5d28a"

case "$MODE" in
    full|--source-only) ;;
    *) echo "Usage: $0 [--source-only]" >&2; exit 1 ;;
esac

mkdir -p "$ROOT/work"
WORK="$(mktemp -d "$ROOT/work/grub-signed-build.XXXXXX")"

fetch_source() {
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

fetch_source grub-efi-amd64-signed_1+2.14+3.dsc \
    66f6b8f0737d22beab2322d9f60d9d6235a3ccd6

fetch_source grub-efi-amd64-signed_1+2.14+3.tar.xz \
    60e9b15469e24b249e5de0aafd17e8df78b81d5f

cd "$WORK"
sha256sum -c "$HERE/sources.sha256"

dpkg-source -x grub-efi-amd64-signed_1+2.14+3.dsc source

patch -d source -p1 --batch --forward --fuzz=0 \
    < "$HERE/patches/0001-synex-backport.patch"

ACTUAL_VERSION="$(dpkg-parsechangelog -l source/debian/changelog --show-field Version)"
[[ "$ACTUAL_VERSION" == "$VERSION" ]]

dpkg-source -b source

if [[ "$MODE" == "--source-only" ]]; then
    echo "Source artifacts: $WORK"
    exit 0
fi

mkdir -p "$WORK/input" "$WORK/output"

cp "$WORK"/grub-efi-amd64-signed_"$VERSION".{dsc,tar.xz} \
    "$WORK/input/"

for filename in \
    grub2-common_2.14-3_amd64.deb \
    grub-efi-amd64-unsigned_2.14-3_amd64.deb
do
    if [[ -n "${BIN_DIR:-}" ]]; then
        cp "$BIN_DIR/$filename" "$WORK/input/$filename"
    else
        curl --fail --location --retry 3 \
            "https://snapshot.debian.org/archive/debian/20260625T000000Z/pool/main/g/grub2/$filename" \
            --output "$WORK/input/$filename"
    fi
done

(
    cd "$WORK/input"
    sha256sum -c "$HERE/build-inputs.sha256"
)

docker run --rm -i \
    --mount "type=bind,src=$WORK/input,dst=/input,readonly" \
    --mount "type=bind,src=$WORK/output,dst=/output" \
    -e HOST_UID="$(id -u)" \
    -e HOST_GID="$(id -g)" \
    "$IMAGE" bash -s <<'CONTAINER' 2>&1 | tee "$WORK/build.log"
set -eu

export DEBIAN_FRONTEND=noninteractive

apt-get update

apt-get install -y --no-install-recommends \
    build-essential debhelper sbsigntool \
    /input/grub2-common_2.14-3_amd64.deb \
    /input/grub-efi-amd64-unsigned_2.14-3_amd64.deb

dpkg-query -W \
    debhelper sbsigntool grub2-common grub-efi-amd64-unsigned

useradd -m -s /bin/bash builder

mkdir -p /tmp/signed-build
cp /input/*.dsc /input/*.tar.xz /tmp/signed-build/
chown -R builder:builder /tmp/signed-build

runuser -u builder -- bash -ec '
    cd /tmp/signed-build
    dpkg-source -x *.dsc source
    cd source
    dpkg-checkbuilddeps
    dpkg-buildpackage -us -uc -b
'

cd /tmp/signed-build
cp *.deb *.buildinfo *.changes /output/
chown "$HOST_UID:$HOST_GID" /output/*
CONTAINER

echo "Build artifacts: $WORK/output"
