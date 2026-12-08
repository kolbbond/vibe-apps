#!/bin/bash
# Regenerate docs/vvavviz.gif, the README hero: vvavviz's plasma (terrain view) reacting to a track.
#
#   docs/make-hero-gif.sh TRACK [START_S] [PRESET] [DISPLAY]
#
# TRACK     any audio file vvavviz can decode (the shipped GIF uses "Hit and Run" by section31,
#           CC0, https://opengameart.org/content/hit-and-run, from 25 s in)
# START_S   where in the track to start (default 25)
# PRESET    plasma preset (default neon)
# DISPLAY   flat, terrain or planet (default terrain)
#
# Needs a built vvavviz (make), ffmpeg and a desktop session to open the window in. Plays muted.
# Records 600 frames (about 10 s; the fluid needs a few seconds to fill), keeps frames 300-599,
# center-crops to 16:9 and writes a 720 px wide, 15 fps GIF (about 4 MB).
set -euo pipefail

track=${1:?usage: $0 TRACK [START_S] [PRESET] [DISPLAY]}
start=${2:-25}
preset=${3:-neon}
display=${4:-terrain}

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
bin=$repo/build/bin/vvavviz
[ -x "$bin" ] || { echo "no $bin: run make first"; exit 1; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

ffmpeg -v error -y -ss "$start" -t 30 -i "$track" -ac 2 -ar 44100 "$work/excerpt.wav"
"$bin" --plasma --preset "$preset" --display "$display" --mute \
       --record "$work/frames" --frames 600 "$work/excerpt.wav" | tee "$work/log" | grep '^record:'

# the frame rate vvavviz actually achieved, so the GIF plays at real speed
fps=$(sed -nE 's/^record: .*\(([0-9.]+) fps\)$/\1/p' "$work/log")

# crop to 16:9 from the middle of whatever size the window got
ffmpeg -v error -y -framerate "$fps" -start_number 300 -i "$work/frames/frame_%05d.ppm" -frames:v 300 \
       -vf "crop=iw:'min(ih,trunc(iw*9/16/2)*2)',fps=15,scale=720:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=128:stats_mode=full[p];[b][p]paletteuse=dither=bayer:bayer_scale=3" \
       "$repo/docs/vvavviz.gif"
ls -l "$repo/docs/vvavviz.gif"
