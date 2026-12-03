#!/bin/sh
# Installs or updates orrery from the latest release:
#   curl -fsSL https://raw.githubusercontent.com/Josemartins-ptc/homebrew-tap/main/install.sh | sh
# Puts the binary in ~/.local/bin (ORRERY_BIN_DIR overrides) and, on Linux,
# adds an app-menu entry.
set -eu

base=${ORRERY_BASE_URL:-https://github.com/Josemartins-ptc/homebrew-tap/releases/latest/download}
bin_dir=${ORRERY_BIN_DIR:-$HOME/.local/bin}

die() {
    echo "orrery: $*" >&2
    exit 1
}

os=$(uname -s)
arch=$(uname -m)
case "$os $arch" in
    "Darwin arm64") target=aarch64-apple-darwin ;;
    "Darwin x86_64") target=x86_64-apple-darwin ;;
    "Linux x86_64") target=x86_64-unknown-linux-gnu ;;
    *) die "no build for $os $arch" ;;
esac

asset=orrery-$target.tar.gz
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "$base/$asset" -o "$tmp/$asset" || die "couldn't download $base/$asset"
curl -fsSL "$base/$asset.sha256" -o "$tmp/$asset.sha256" || die "couldn't download $base/$asset.sha256"

if command -v sha256sum >/dev/null 2>&1; then
    check="sha256sum -c"
else
    check="shasum -a 256 -c"
fi
(cd "$tmp" && $check "$asset.sha256" >/dev/null 2>&1) || die "checksum mismatch for $asset; nothing installed"

tar -xzf "$tmp/$asset" -C "$tmp" orrery
mkdir -p "$bin_dir"
# Copy, then rename over the old binary: works even while the panel is running.
cp "$tmp/orrery" "$bin_dir/.orrery.new"
chmod 755 "$bin_dir/.orrery.new"
mv -f "$bin_dir/.orrery.new" "$bin_dir/orrery"

if [ "$os" = Linux ]; then
    apps=$HOME/.local/share/applications
    mkdir -p "$apps"
    cat > "$apps/orrery.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Orrery
Comment=See your Claude Code sessions, agents and prompts
Exec=$bin_dir/orrery
Terminal=false
Categories=Development;
DESKTOP
fi

echo "Installed $("$bin_dir/orrery" --version)"
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) echo "Add $bin_dir to your PATH to run orrery from a terminal." ;;
esac
echo "Run orrery and click \"Install hooks\"."
