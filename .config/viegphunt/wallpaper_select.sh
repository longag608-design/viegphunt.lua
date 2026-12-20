#!/usr/bin/env bash

if pidof rofi > /dev/null; then
    pkill rofi
fi

wallpapers_dir="$HOME/Pictures/Wallpapers"
shopt -s nullglob
files=("$wallpapers_dir"/*)
shopt -u nullglob

(( ${#files[@]} > 0 )) || exit 1

selected_wallpaper=$(
    for a in "${files[@]}"; do
        [[ -f "$a" ]] || continue
        name="$(basename "$a")"
        printf '%s\0icon\x1f%s\n' "${name%.*}" "$a"
    done | rofi -dmenu -p " "
)

[[ -n "$selected_wallpaper" ]] || exit 0

image_fullname_path=""
for a in "${files[@]}"; do
    [[ -f "$a" ]] || continue
    name="$(basename "$a")"
    if [[ "${name%.*}" == "$selected_wallpaper" ]]; then
        image_fullname_path="$a"
        break
    fi
done

[[ -n "$image_fullname_path" ]] || exit 1

awww img "$image_fullname_path" --transition-type any --transition-duration 2
~/.config/viegphunt/wallpaper_effects.sh
