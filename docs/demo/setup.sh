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
export HOME="$tmp" HC_WORKSPACE="$tmp/handcoding" PATH="$tmp/bin:$PATH"
export XDG_CONFIG_HOME="$HOME/.config" XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state" XDG_CACHE_HOME="$HOME/.cache"
mkdir "$HC_WORKSPACE"
cd "$HC_WORKSPACE"
pack="$root/testdata/leetcode-regression"
cp -R "$pack/pack.yaml" "$pack/problems" .
cat > hc.yaml <<'YAML'
theme: dark
editor: nvim --clean -u demo.vim
python:
  interpreter: python3
YAML

solution=$(hc start two-sum)
cat > "$(dirname "$solution")/demo.vim" <<'VIM'
set number cursorline tabstop=4 shiftwidth=4 noshowmode laststatus=2
set statusline=\ Neovim\ \ %t%m%=%l:%c
colorscheme habamax
VIM
# Prime the build and generated cases before the camera starts.
cp problems/0001-two-sum/reference/solution.go "$solution"
hc test two-sum --all >/dev/null
cat > "$solution" <<'GO'
package main

func twoSum(nums []int, target int) []int {
	seen := map[int]int{}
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
mv demo.gif "$root/docs/images/demo.gif"
