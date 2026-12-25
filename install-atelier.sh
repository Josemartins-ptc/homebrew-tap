#!/bin/sh
# Installs Atelier 0.5.0 for this user, or updates it, without Homebrew:
#   curl -fsSL https://raw.githubusercontent.com/Josemartins-ptc/homebrew-tap/main/install-atelier.sh | sh
# The programs go into ~/.local/bin.
# Written by each release of Atelier, from packaging/tap/install-atelier.sh.in in its repository.
# Change it there, not here.
set -eu

version=0.5.0
releases=${ATELIER_RELEASES:-https://github.com/Josemartins-ptc/homebrew-tap/releases/download}
# Tells Atelier that this script installed it, and which version (INSTALL_MARK in atelier-core).
mark=.atelier-installed

die() {
    echo "atelier: $*" >&2
    exit 1
}

sha256() {
    if command -v sha256sum > /dev/null 2>&1; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1
}

# Sets target and checksum to those of this computer.
choose() {
    computer="$(uname -s) $(uname -m)"
    case $computer in
        "Darwin arm64") target=aarch64-apple-darwin checksum=23e70496ac6c9531d224191be01d15d7efd23056bbd4f109bac85fbcd5e7ce99 ;;
        "Darwin x86_64") target=x86_64-apple-darwin checksum=c443df071e65b9906a84c392df0f59051a43b1a48e116b1c89e22250f0d8fcbb ;;
        "Linux x86_64") target=x86_64-unknown-linux-gnu checksum=289cfea2435431cb756ce8cdcdd1f1264154ddb9cf6c52362fec0b36b11e28b2 ;;
        *) die "there is no Atelier for this computer ($computer)" ;;
    esac
}

# What a shell starts for "atelier" is this one, another one, or none.
say_how_to_start() {
    echo "Start it with: $bin/atelier"
    found=$(command -v atelier || true)
    case $found in
        "$bin/atelier") ;;
        "") echo "To start it with just \"atelier\", add $bin to your PATH." ;;
        *) echo "Careful: \"atelier\" alone starts another copy, $found" ;;
    esac
    echo "The first start adds it to your applications. Then open Settings and press Connect."
}

main() {
    choose
    bin=$HOME/.local/bin
    mkdir -p "$bin"
    bin=$(cd "$bin" && pwd)
    # Beside the programs: from there each takes its place in one step, also while Atelier runs.
    new=$(mktemp -d "$bin/.atelier-new.XXXXXX")
    trap 'rm -rf "$new"' EXIT
    trap 'exit 1' HUP INT TERM

    echo "Downloading Atelier $version..."
    address=$releases/atelier-v$version/atelier-$target.tar.gz
    curl -fsSL "$address" -o "$new/archive" || die "could not download $address; nothing is changed"
    [ "$(sha256 "$new/archive")" = "$checksum" ] || die "the download has the wrong checksum; nothing is changed"
    # Owned by the user, also when that is root.
    tar -xzof "$new/archive" -C "$new" atelier atelier-hook
    "$new/atelier" --version > /dev/null < /dev/null ||
        die "Atelier does not run on this computer; nothing is changed. On Linux it needs glibc 2.35 or newer, as in Ubuntu 22.04"

    was_there=
    if [ -e "$bin/atelier" ]; then was_there=yes; fi
    echo "$version" > "$new/mark"
    # The mark last: Atelier reads it to say that a new version waits.
    mv -f "$new/atelier-hook" "$bin/atelier-hook"
    mv -f "$new/atelier" "$bin/atelier"
    mv -f "$new/mark" "$bin/$mark"

    echo "Installed Atelier $version."
    if [ -n "$was_there" ]; then
        echo "If it is open: Quit Atelier and open it again."
    else
        say_how_to_start
    fi
}

# On the last line, so that a script that is cut off on its way does nothing.
main
