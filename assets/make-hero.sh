#!/usr/bin/env bash
# Build the staged-page hero loop from real build captures.
#
#   ./assets/make-hero.sh
#
# Three portrait captures become a 7.6-second 1280x720 loop: each sits on a
# blurred version of itself, drifts in slightly, and crossfades to the next.
# The same file is reused on the live launch page and in social posts.
set -euo pipefail
cd "$(dirname "$0")"

ffmpeg -hide_banner -loglevel error -y \
  -i journey.png \
  -i family.png \
  -i route.png \
  -filter_complex "\
[0:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,gblur=sigma=36,eq=brightness=-0.22:saturation=0.85[bg0];\
[0:v]scale=-1:620,setsar=1[fg0];\
[bg0][fg0]overlay=(W-w)/2:(H-h)/2,zoompan=z='min(zoom+0.0007,1.06)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=90:s=1280x720:fps=30,setsar=1[s0];\
[1:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,gblur=sigma=36,eq=brightness=-0.22:saturation=0.85[bg1];\
[1:v]scale=-1:620,setsar=1[fg1];\
[bg1][fg1]overlay=(W-w)/2:(H-h)/2,zoompan=z='min(zoom+0.0007,1.06)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=90:s=1280x720:fps=30,setsar=1[s1];\
[2:v]scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720,gblur=sigma=36,eq=brightness=-0.22:saturation=0.85[bg2];\
[2:v]scale=-1:620,setsar=1[fg2];\
[bg2][fg2]overlay=(W-w)/2:(H-h)/2,zoompan=z='min(zoom+0.0007,1.06)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=90:s=1280x720:fps=30,setsar=1[s2];\
[s0][s1]xfade=transition=fade:duration=0.7:offset=2.3[x1];\
[x1][s2]xfade=transition=fade:duration=0.7:offset=4.6[x2];\
[x2]fade=t=in:st=0:d=0.4,fade=t=out:st=7.1:d=0.5,format=yuv420p[v]" \
  -map "[v]" -an -c:v libx264 -preset slow -crf 23 -movflags +faststart hero-loop.mp4

ffmpeg -hide_banner -loglevel error -y -ss 1.2 -i hero-loop.mp4 -frames:v 1 -q:v 3 hero-loop-poster.jpg
ls -lh hero-loop.mp4 hero-loop-poster.jpg
