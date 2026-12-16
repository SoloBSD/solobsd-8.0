
#!/bin/ksh
set -eu

PROJECT="$HOME/work/solobsd-8.0"
IMAGE="$PROJECT/download/install80.img"
SITE="$PROJECT/release/site80.tgz"
OUTPUT="$PROJECT/release/solobsd-8.0-amd64.img"
MOUNTPOINT="/mnt/solobsd"

if [ ! -f "$IMAGE" ]; then
    echo "Missing official install80.img"
    exit 1
fi

if [ ! -f "$SITE" ]; then
    echo "Missing site80.tgz; run build-site.sh first."
    exit 1
fi

# Work on a copy. Never modify the downloaded original.
cp "$IMAGE" "$OUTPUT"

mkdir -p "$MOUNTPOINT"

VND=""

cleanup() {
    if mount | grep -q "$MOUNTPOINT"; then
        umount "$MOUNTPOINT"
    fi

    if [ -n "$VND" ]; then
        vnconfig -u "$VND" || true
    fi
}

trap cleanup EXIT INT TERM

echo "Attaching customized image..."
VND=$(vnconfig "$OUTPUT")

echo "Attached as $VND"

echo "Mounting installer filesystem..."
mount "/dev/${VND}a" "$MOUNTPOINT"

if [ ! -f "$MOUNTPOINT/index.txt" ]; then
    echo "ERROR: index.txt not found on installer filesystem."
    echo "Inspect the mounted image before continuing."
    exit 1
fi

echo "Copying SoloBSD installation set..."
cp "$SITE" "$MOUNTPOINT/site80.tgz"

# Add the custom set to the installer's available set list.
if ! grep -qx 'site80.tgz' "$MOUNTPOINT/index.txt"; then
    echo 'site80.tgz' >> "$MOUNTPOINT/index.txt"
fi

sync

echo "Installer set directory:"
ls -lh "$MOUNTPOINT"

echo "Unmounting image..."
umount "$MOUNTPOINT"

vnconfig -u "$VND"
VND=""

echo "Customized image created:"
ls -lh "$OUTPUT"

sha256 "$OUTPUT" > "$OUTPUT.sha256"

echo "Image checksum:"
cat "$OUTPUT.sha256"
