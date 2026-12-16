#!/bin/ksh
set -eu

PROJECT="$HOME/work/solobsd-8.0"
SITE="$PROJECT/site"
RELEASE="$PROJECT/release"

mkdir -p "$RELEASE"

# The installation hook must be executable.
chmod 755 "$SITE/install.site"

# Create a root-relative OpenBSD installation set.
cd "$SITE"
tar -czphf "$RELEASE/site80.tgz" .

# Verify archive contents.
tar -tzf "$RELEASE/site80.tgz"

# Save checksum.
cd "$RELEASE"
sha256 site80.tgz > site80.tgz.sha256

echo "Created:"
ls -lh site80.tgz site80.tgz.sha256
