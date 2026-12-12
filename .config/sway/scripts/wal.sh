#!/bin/bash

dir="${WALL_DIR:-$HOME/Pictures/Wallpapers}"
cache="${XDG_CACHE_HOME:-$HOME/.cache}"
wal="$cache/wal"

mkdir -p "$cache"

apply() {
    local old
    old=$(pgrep -x swaybg)
    setsid -f swaybg -i "$1" -m fill >/dev/null 2>&1
    [[ -n $old ]] && kill $old
    printf '%s\n' "$1" > "$wal"
}

# pick a random image, avoiding the current one when there's a choice
random() {
    local pool current pick
    pool=$(find "$dir" -type f \( -iname '*.jpg' -o -iname '*.jpeg' \
            -o -iname '*.png' -o -iname '*.webp' \) 2>/dev/null)
    [[ -n $pool ]] || return 1
    [[ -f $wal ]] && current=$(<"$wal")
    pick=$(grep -vxF -- "$current" <<<"$pool" | shuf -n1)
    [[ -n $pick ]] || pick=$(shuf -n1 <<<"$pool")
    printf '%s\n' "$pick"
}

pick_random() {
    local img
    if ! img=$(random); then
        echo "wal.sh: no images found in $dir" >&2
        exit 1
    fi
    apply "$img"
}

# -r: new random wallpaper
if [[ $1 == -r ]]; then
    pick_random
    exit 0
fi

# arg given: set that image and remember it
if [[ -n $1 ]]; then
    if [[ ! -f $1 ]]; then
        echo "wal.sh: not a file: $1" >&2
        exit 1
    fi
    apply "$(realpath -- "$1")"
    exit 0
fi

# no arg: reuse the remembered wallpaper if it still exists
if [[ -f $wal && -f $(<"$wal") ]]; then
    apply "$(<"$wal")"
    exit 0
fi

# nothing remembered: pick a random one
pick_random
