#!/bin/sh
set -e
cd "$(dirname "$0")"

docker run --rm --privileged -v "$PWD:/work" -w /work debian:trixie sh -c '
set -e
apt-get update
apt-get install -y live-build xorriso squashfs-tools librsvg2-bin ca-certificates
sh build.sh
'
