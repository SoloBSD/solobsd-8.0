
#!/bin/ksh
set -eu

BASE="https://cdn.openbsd.org/pub/OpenBSD/8.0/amd64"
WORK="$HOME/work/solobsd-8.0"
DOWNLOAD="$WORK/download"

mkdir -p "$DOWNLOAD"
cd "$DOWNLOAD"

ftp "$BASE/install80.img"
ftp "$BASE/SHA256"
ftp "$BASE/SHA256.sig"

echo "Checking official image checksum..."
sha256 -C SHA256 install80.img

echo "Checking official release signature..."
signify -Cp /etc/signify/openbsd-80-base.pub \
    -x SHA256.sig install80.img

echo "Official installer verified."
