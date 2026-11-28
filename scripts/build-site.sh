#!/bin/sh
# Assembles viz-advisor's web page into one folder. The catalog repo (zepedrosilva/plugins) runs this
# to publish it at zepedro.com/plugins/viz-advisor/.
# Usage: sh scripts/build-site.sh <out-dir>
set -eu
out="${1:?usage: build-site.sh <out-dir>}"
cd "$(dirname "$0")/.."
mkdir -p "$out"
cp -R site/. "$out/"
echo "build-site: wrote $out"
