#!/bin/bash

[[ -f "$HOME/.cache/theme/colors.sh" ]] && source "$HOME/.cache/theme/colors.sh"

BG="${BG:-#111111}"
FG="${FG:-#555555}"
FG_HI="${FG_HI:-#c8c8c8}"
FG_TERM="${FG_TERM:-#fbf1c7}"
ACCENT="${ACCENT:-#5a8a5a}"
BORDER_HI="${BORDER_HI:-#555555}"

bemenu-run -l 20 -c -W 0.3 -B 1 -p "" -C -T -i \
    -fn "SauceCodePro Nerd Font 12" \
    --cb "$BG" --cf "$ACCENT" \
    --hb "$BG" --hf "$FG_HI" \
    --ab "$BG" --af "$FG" \
    --nb "$BG" --nf "$FG" \
    --fb "$BG" --ff "$ACCENT" \
    --tb "$BG" --tf "$FG_TERM" \
    --bdr "$BORDER_HI"
