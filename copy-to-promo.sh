#!/usr/bin/env bash
# Copy the fishbowl into the promo site, which shows it in its home-page hero as fishbowl/index.html?embed=1.
# Replaces index.html and fonts/ in the promo site's fishbowl/ folder. It doesn't commit or push anything:
# do that in the promo site as usual.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
site="$here/../../promo/tfish_promo02"
dest="$site/fishbowl"

if [ ! -d "$site" ]; then
    echo "The promo site isn't at $site" >&2
    exit 1
fi

mkdir -p "$dest"
rm -rf "$dest/fonts"
cp "$here/index.html" "$dest/index.html"
cp -R "$here/fonts" "$dest/fonts"

commit="$(git -C "$here" log -1 --format='%h %s')"
extra=""
git -C "$here" diff --quiet HEAD -- index.html fonts || extra=", plus changes not yet committed"
echo "Copied the fishbowl ($commit$extra) to $(cd "$dest" && pwd)"
