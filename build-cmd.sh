#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# autobuild build script: fetches the pinned Tracy tag and stages its public/ folder unchanged.
cd "$(dirname "$0")"
set -eux

version="$(tr -d '\r\n' < VERSION.txt)"
commit="$(tr -d '\r\n' < TRACY_COMMIT)"
stage="$(pwd)/stage"
rm -rf stage/include stage/LICENSES download
mkdir -p "$stage/include/tracy" "$stage/LICENSES"

git -c core.autocrlf=false clone --quiet --depth 1 --branch "v$version" https://github.com/wolfpld/tracy.git download
actual="$(git -C download rev-parse HEAD)"
if [ "$actual" != "$commit" ]; then
    echo "tag v$version is commit $actual, not the pinned $commit" >&2
    exit 1
fi

cp -a download/public/. "$stage/include/tracy/"
cp download/LICENSE "$stage/LICENSES/tracy_license.txt"

build=${AUTOBUILD_BUILD_ID:=0}
echo "$version.$build" > "$stage/VERSION.txt"
