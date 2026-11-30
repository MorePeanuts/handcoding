<div align="center">

# <img src="docs/images/logo.svg" width="40" align="absmiddle" alt=""> HandCoding

**Practice coding problems by hand, in your own editor, judged on your own machine.**

[![CI](https://github.com/MorePeanuts/handcoding/actions/workflows/ci.yml/badge.svg)](https://github.com/MorePeanuts/handcoding/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MorePeanuts/handcoding?include_prereleases&sort=semver)](https://github.com/MorePeanuts/handcoding/releases)
[![Go](https://img.shields.io/github/go-mod/go-version/MorePeanuts/handcoding)](go.mod)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

English · [简体中文](README_zh.md)

</div>

<p align="center"><img src="docs/images/demo.gif" alt="The hc TUI shows a Two Sum test returning the same index twice. After a fix in Neovim, all nine cases pass and the saved submission shows the corrected Go code."></p>

> [!WARNING]
> handcoding is in early development (`v0.x`). Until 1.0, the CLI, the configuration, the problem format and the data layout may change incompatibly, and an upgrade may require re-initializing your workspace.

## Why

Coding agents now write a large share of the code that ships, and for experienced developers that is a real gain. But reviewing, steering and debugging that code depends on judgment, and that judgment comes from having written a lot of code yourself. You still have to practice: read a problem, pick a data structure, get an index off by one, and find the bug in a debugger.

Online judges make that practice harder than it needs to be:

- You need to be online.
- The debugger is a paid feature.
- Hidden test cases tell you that you failed, not why.
- You code in a browser instead of the editor you know.

Command-line clients bring your editor back, but they still send your code to the cloud to be judged.

**handcoding (`hc`) runs the whole loop locally.** Problems live on disk. You write solutions in Neovim, VS Code or whatever you like. `hc` builds, runs, judges and debugs them on your machine, and every test case is a file you can read.

## Features

- **Local judge.** Supports Go, Python, C, C++, Java, JavaScript and TypeScript, plus design problems (`LRUCache`), in-place problems, linked lists, binary trees, character grids, floating-point tolerance, any-order answers, and checkers for problems with many valid answers or random output, encoders judged by decoding (Serialize and Deserialize Binary Tree), and large inputs built by generators rather than stored. No network needed.
- **Real debuggers.** `hc debug` starts Delve or pdb stopped at your function. `--headless` serves DAP for nvim-dap or VS Code.
- **Interactive TUI.** A problem list in the style of rustlings, a tab per pack with its progress, and the statement, its images, test results and submission history in one place. Your editor stays in the next pane.
- **Personal groups.** Keep ordered review lists and study plans alongside a pack's groups, through `hc group` or the TUI. Pack updates preserve your lists. See [personal groups](docs/how-to-use.md#personal-groups).
- **LeetCode import.** `hc fetch 146` downloads the statement, its images, the signature, starter code and the examples. With `locales: [en, zh-CN]` in `packs/local/pack.yaml`, `hc fetch --site cn` keeps both the English and the Chinese statement, and `i` in the TUI switches between them.
- **LeetCode submission.** `hc leetcode submit two-sum` sends your solution to your own LeetCode account and shows LeetCode's verdict, and `hc leetcode test` runs it there on the examples. Log in once with your browser's session (`hc leetcode login`).
- **Agent-written test cases.** `hc gen` has Claude Code or Codex decide how a problem is judged (any order? several valid answers?) and write a reference solution and test inputs. Expected outputs come from running the reference, not from the model's guess. `hc fix` repairs a wrong case.
- **Open problem format.** Problems are plain directories: YAML, Markdown and JSON Lines. Write your own and share them as packs: git repositories that `hc pack install` installs and `hc pack update` keeps current.
- **History.** Every submission keeps its code and judge report, so you can review, restore or delete it.

## Install

```sh
go install github.com/MorePeanuts/handcoding/cmd/hc@latest
```

Prebuilt binaries for Linux and macOS are on the [releases page](https://github.com/MorePeanuts/handcoding/releases).

hc runs on Linux and macOS. Windows is not supported: on Windows, install and use hc inside [WSL](https://learn.microsoft.com/windows/wsl/install), where it works as on Linux.

You need Go 1.22+ to solve in Go, and Python 3.12+ in any language: besides Python solutions, Python runs the generators and checkers that most problems have. The easiest way to get it is [uv](https://docs.astral.sh/uv/getting-started/installation/) (recommended; `brew install uv`, or `curl -LsSf https://astral.sh/uv/install.sh | sh`), which downloads a Python even where the system one is too old (macOS ships 3.9); a Python 3.12+ on PATH works too. `hc init` sets up a virtual environment for it in the workspace, and says how to get uv or Python if it finds neither. C solutions use a local C11-capable compiler (default `gnu11`), with GCC/GDB on Linux and Clang/LLDB on macOS. hc downloads verified yyjson and uthash files into `.hc/c` on C initialization or first use, then reuses them offline. Optional GLib development files and pkg-config are user-installed. C++ solutions additionally need a local compiler and standard library supporting the selected C++ standard (minimum C++17, default C++23); use GDB (Linux) or LLDB (macOS) for terminal debugging. On C++ initialization or first use, hc downloads a checksum-verified JSON header into `.hc/cpp`; subsequent runs reuse it offline, without a C++ package manager. Java solutions need a local JDK 17 or later, with jdb for terminal debugging. JavaScript/TypeScript use local Node.js 22+; TypeScript also needs a local `tsc` 5.7+. Local npm prepares the locked LeetCode libraries under the workspace’s `.hc/node` on JS/TS initialization or first use; after setup they work offline. hc installs neither Node, npm nor TypeScript. Neither the repository nor the hc binary contains these third-party libraries. Optional extras:

- [Delve](https://github.com/go-delve/delve) for debugging Go;
- `claude` or `codex` for generating test cases.

Run `hc doctor` to check the selected language and Python, or add `--debug` to check its debugger. Select Go tools with `go.command` and `go.debugger` in `hc.yaml`; hc uses tools you provide. See [toolchain configuration and diagnostics](docs/how-to-use.md#toolchains-and-environment-diagnostics).

## Quick start

```sh
hc init                 # create an empty workspace in ~/handcoding
hc pack install https://github.com/MorePeanuts/leetcode.hc.git   # the official LeetCode pack
hc                      # open the problem list
```

To solve in Python by default, run `hc init --lang python` instead. If `hc init` finds neither uv nor Python 3.12+, it creates the workspace, prints how to install them and exits with an error; install one, then run `hc env sync` in the workspace. A new workspace starts with no problems. [leetcode.hc](https://github.com/MorePeanuts/leetcode.hc) is the official pack of ready-made LeetCode problems, with English and Chinese statements and Go and Python references: `hc pack install` clones it into `packs/` and records it in `hc.yaml`, and `hc pack update` brings its new problems (see [packs](docs/how-to-use.md#packs)). Your own problems live in the workspace's `packs/local/problems/`: `hc fetch two-sum` imports one from LeetCode and `hc gen two-sum` has a coding agent write its test cases and judge rule, `hc new` scaffolds one from scratch, and `hc import` copies problem directories in.

Press `enter` on a problem. `hc` shows the statement, creates `solution.go` from the template and copies its path to the clipboard. Open it in your editor next door, then press `t` to test and `s` to submit.

To jump straight to a problem's TUI detail screen, run `hc show two-sum`. Viewing alone creates no solution. Use `hc show two-sum --raw` to print its Markdown; piping or redirecting the command also prints Markdown.

In the TUI, `:show two-sum` (or `:view`) also only views; `:open two-sum` creates a missing template like Enter. Use `:help` for the searchable TUI guide, and `:q` to quit. Press `,` or use `:settings` for [workspace and pack settings](docs/how-to-use.md#settings-page), including environment diagnostics.

> [!TIP]
> Statement images are shown at full resolution in kitty and Ghostty, and in [herdr](https://herdr.dev) when the terminal around it supports kitty graphics. If images inside herdr come out blank, your terminal lacks kitty graphics: set `images: blocks` in `hc.yaml`. See [statement images](docs/how-to-use.md#configuration).

Every action also has a command:

```sh
hc start two-sum -e     # create the solution and open it in your editor
hc test two-sum         # run the examples
hc submit two-sum       # judge on all cases and record the submission
hc debug two-sum        # debug the first failing case (-c 4: case 4)
```

## Documentation

- [Usage guide](docs/how-to-use.md): the TUI, every command, configuration, debugging and agents
- [Problem protocol](docs/protocol.md): the specification of the problem format, for writing your own problems; `hc docs protocol` prints it, or one section of it
- [Writing packs](docs/packs.md): creating a pack with `hc pack init`, checking it in CI, and publishing it
- [Contributing](CONTRIBUTING.md): development, and how to add a language

## Roadmap

Planned:

- more languages: C, Rust;
- problem packs with an official LeetCode bank;
- notes, and AI hints that never give away the answer;
- an open problem store.

Progress is tracked in the [milestones](https://github.com/MorePeanuts/handcoding/milestones).

## Contributing

Bug reports and ideas are welcome in [issues](https://github.com/MorePeanuts/handcoding/issues). See [CONTRIBUTING.md](CONTRIBUTING.md) for how to build and test.

## License

[MIT](LICENSE)
