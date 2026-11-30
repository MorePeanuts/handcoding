#!/bin/sh
# Record the README demo with this checkout and the bundled Two Sum problem.
# From the repository root: uv run --locked docs/demo/setup.sh
set -eu
root=$(cd "$(dirname "$0")/../.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
tmp=$(cd "$tmp" && pwd -P)

go build -C "$root" -o "$tmp/bin/hc" ./cmd/hc
# Keep Go's toolchain and build cache available after switching homes.
GOCACHE=$(go env GOCACHE)
GOPATH=$(go env GOPATH)
export GOCACHE GOPATH
nvim_app=${NVIM_APPNAME:-nvim}
nvim_config="${XDG_CONFIG_HOME:-$HOME/.config}/$nvim_app"
nvim_data="${XDG_DATA_HOME:-$HOME/.local/share}/$nvim_app"
export HOME="$tmp" HC_WORKSPACE="$tmp/handcoding" PATH="$tmp/bin:$PATH"
export XDG_CONFIG_HOME="$HOME/.config" XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state" XDG_CACHE_HOME="$HOME/.cache"
# Keep the editor's settings and installed plugins, with fresh history and sessions.
if [ -d "$nvim_config" ]; then
    mkdir -p "$XDG_CONFIG_HOME/$nvim_app" "$XDG_DATA_HOME/$nvim_app"
    cp -R "$nvim_config/." "$XDG_CONFIG_HOME/$nvim_app/"
    for dir in lazy mason site; do
        if [ -d "$nvim_data/$dir" ]; then
            cp -R "$nvim_data/$dir" "$XDG_DATA_HOME/$nvim_app/"
        fi
    done
fi
mkdir "$HC_WORKSPACE"
cd "$HC_WORKSPACE"
pack="$root/testdata/leetcode-regression"
cp -R "$pack/pack.yaml" "$pack/problems" .
cat > hc.yaml <<'YAML'
theme: dark
editor: nvim -i NONE
python:
  interpreter: python3
YAML

solution=$(hc start two-sum)
# Prime the build and generated cases before the camera starts.
cp problems/0001-two-sum/reference/solution.go "$solution"
hc test two-sum --all >/dev/null
cat > "$solution" <<'GO'
package main

func twoSum(nums []int, target int) []int {
	seen := map[int]int{}
	// Look for the partner before saving the current index.
	for i, x := range nums {
		seen[x] = i
		if j, ok := seen[target-x]; ok {
			return []int{j, i}
		}
	}
	return nil
}
GO

unset NO_COLOR
export COLORTERM=truecolor
vhs "$root/docs/demo/demo.tape"
# Encode the two captured layers directly to preserve their 20 ms frame timing.
set -- -v error -nostdin \
    -framerate 50 -i frames/frame-text-%05d.png \
    -framerate 50 -i frames/frame-cursor-%05d.png
terminal='[0:v][1:v]overlay=format=rgb,pad=1200:720:16:16:color=0x1e1e2e'
ffmpeg "$@" -filter_complex "$terminal,palettegen" -frames:v 1 palette.png
ffmpeg "$@" -i palette.png -filter_complex "${terminal}[term];[term][2:v]paletteuse=dither=bayer" -loop 0 demo.gif
mv demo.gif "$root/docs/images/demo.gif"
