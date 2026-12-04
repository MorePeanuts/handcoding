<div align="center">

# <img src="docs/images/logo.svg" width="40" align="absmiddle" alt=""> HandCoding

**亲手写代码刷题：用你自己的编辑器，在你自己的机器上判题。**

[![CI](https://github.com/MorePeanuts/handcoding/actions/workflows/ci.yml/badge.svg)](https://github.com/MorePeanuts/handcoding/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MorePeanuts/handcoding?include_prereleases&sort=semver)](https://github.com/MorePeanuts/handcoding/releases)
[![Go](https://img.shields.io/github/go-mod/go-version/MorePeanuts/handcoding)](go.mod)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[English](README.md) · 简体中文

</div>

<p align="center"><img src="docs/images/demo.gif" alt="hc 的 TUI 显示「两数之和」的测试返回了两个相同的下标。在 Neovim 中修复后，提交通过全部 9 个用例，历史记录中可以查看修正后的 Go 代码。"></p>

> [!WARNING]
> 本项目处于早期开发阶段（`v0.x`）。在 1.0 之前，命令行接口、配置文件、题目格式和数据结构都可能发生不兼容的变化，升级后可能需要重新初始化工作区。

## 为什么做这个工具

编码智能体已经能写出大量上线代码，对资深开发者来说，这是实实在在的效率提升。但要审查、引导和调试这些代码，靠的是判断力，而判断力来自自己亲手写过大量代码。所以练习仍然绕不开：读懂题目，选对数据结构，写错一个下标，再用调试器把它找出来。

在线判题平台让这种练习变得没必要地麻烦：

- 必须联网；
- 调试器要付费；
- 隐藏用例只告诉你错了，不告诉你错在哪；
- 只能在浏览器里写，用不了自己熟悉的编辑器。

命令行客户端解决了编辑器的问题，但代码仍然要发到云端去判。

**handcoding（`hc`）把整个流程搬到本地。** 题目就是磁盘上的文件。你用 Neovim、VS Code 或任何喜欢的编辑器写解答，`hc` 在本机编译、运行、判题和调试，每一个测试用例都是你能直接打开看的文件。

## 功能

- **本地判题**：支持 Go、Python、C、C++、Java、JavaScript 和 TypeScript，题型包括设计题（`LRUCache`）、原地修改、链表、二叉树、字符矩阵、浮点误差、任意顺序答案，为合法答案很多或输出随机的题目准备的判题程序，通过解码来评判的编码器（二叉树的序列化与反序列化），以及由生成器构造而不必存储的大规模输入。不需要联网。
- **真正的调试器**：`hc debug` 启动 Delve 或 pdb，停在你的函数入口；`--headless` 提供 DAP 服务，可用 nvim-dap 或 VS Code 连接。
- **交互界面**：rustlings 风格的题目列表，每个题目包一个标签并显示进度；题面、配图、测试结果和提交历史都在同一个界面里，编辑器开在旁边的窗格。
- **个人分组**：通过 `hc group` 或交互界面保存有序的复习题单和学习计划，与题目包分组并存，更新题目包时会保留。见[个人分组](docs/how-to-use_zh.md#个人分组)。
- **导入 LeetCode 题目**：`hc fetch 146` 下载题面、配图、函数签名、起始模板和示例。在 `packs/local/pack.yaml` 中设置 `locales: [en, zh-CN]` 后，`hc fetch --site cn` 会同时保留英文和中文题面，在交互界面中按 `i` 切换。
- **提交到 LeetCode**：`hc leetcode submit two-sum` 把解答提交到你自己的 LeetCode 账号并显示 LeetCode 的判定结果，`hc leetcode test` 在 LeetCode 上用示例运行它。只需用浏览器的会话登录一次（`hc leetcode login`）。
- **智能体生成测试用例**：`hc gen` 让 Claude Code 或 Codex 判断题目该怎么判（顺序是否重要？是否有多个正确答案？），并写参考解和测试输入。期望输出由 hc 运行参考解得到，而不是让模型猜。用例有错时，用 `hc fix` 修复。
- **开放的题目格式**：一道题就是一个普通目录，由 YAML、Markdown 和 JSON Lines 文件组成。可以自己出题，并以题目包的形式分享：题目包是 git 仓库，用 `hc pack install` 安装，用 `hc pack update` 更新。
- **提交历史**：每次提交都保存代码和判题结果，可以回看、恢复或删除。

## 安装

```sh
go install github.com/MorePeanuts/handcoding/cmd/hc@latest
```

Linux 和 macOS 的预编译二进制文件见 [Releases 页面](https://github.com/MorePeanuts/handcoding/releases)。

hc 支持 Linux 和 macOS，不支持 Windows：在 Windows 上请在 [WSL](https://learn.microsoft.com/windows/wsl/install) 中安装和使用 hc，用法与 Linux 相同。

用 Go 答题需要 Go 1.22+；无论用哪种语言答题都需要 Python 3.12+：除了运行 Python 解答，大多数题目带有的生成器和判题程序也用 Python 运行。最简单的办法是安装 [uv](https://docs.astral.sh/uv/getting-started/installation/)（推荐；`brew install uv`，或 `curl -LsSf https://astral.sh/uv/install.sh | sh`），即使系统自带的 Python 太旧（macOS 自带 3.9），它也会下载一个新版本；PATH 上的 Python 3.12+ 也可以。`hc init` 会在工作区中为它创建虚拟环境，两者都找不到时会说明如何安装。C 解答需要本地支持 C11 的编译器（默认 `gnu11`），Linux 使用 GCC/GDB，macOS 使用 Clang/LLDB。C 初始化或首次使用时把校验过的 yyjson、uthash 下载到 `.hc/c`，之后离线复用；可选的 GLib 开发文件及 pkg-config 由用户本地安装。C++ 解答还需要支持所选标准的本地编译器和标准库（最低 C++17，默认 C++23），终端调试使用 GDB（Linux）或 LLDB（macOS）。C++ 初始化或首次使用时，hc 会将经过校验的 JSON 头文件下载到 `.hc/cpp`，后续离线复用，无需 C++ 包管理器。Java 解答需要本地 JDK 17 或更高版本，终端调试使用 jdb。JavaScript/TypeScript 使用本地 Node.js 22+；TypeScript 还需要本地 `tsc` 5.7+。JS/TS 初始化或首次使用时，由本地 npm 按锁文件把 LeetCode 库安装到工作区 `.hc/node`，准备完成后可离线使用。hc 不安装 Node、npm 或 TypeScript，仓库和 hc 二进制也不包含这些第三方库。以下为可选依赖：

- [Delve](https://github.com/go-delve/delve)：调试 Go；
- `claude` 或 `codex`：生成测试用例。

用 `hc doctor` 检查所选语言和 Python，加上 `--debug` 检查调试器。可以在 `hc.yaml` 中用 `go.command` 和 `go.debugger` 指定自己安装的 Go 工具，详见[工具链配置与环境诊断](docs/how-to-use_zh.md#工具链配置与环境诊断)。

## 快速开始

```sh
hc init                 # 在 ~/handcoding 创建一个空的工作区
hc pack install https://github.com/MorePeanuts/leetcode.hc.git   # 官方 LeetCode 题目包
hc                      # 打开题目列表
```

如果默认用 Python 解题，改为执行 `hc init --lang python`。如果 `hc init` 既找不到 uv 也找不到 Python 3.12+，它仍会创建工作区，然后说明如何安装并以错误退出；装好其中之一后，在工作区中运行 `hc env sync`。新建的工作区里没有题目。[leetcode.hc](https://github.com/MorePeanuts/leetcode.hc) 是官方的 LeetCode 题目包，题面有中英文两种，参考解有 Go 和 Python 两种：`hc pack install` 把它克隆到 `packs/` 下并记录在 `hc.yaml` 中，`hc pack update` 获取它新增的题目（见[题目包](docs/how-to-use_zh.md#题目包)）。你自己的题目存放在工作区的 `packs/local/problems/` 下：`hc fetch two-sum` 从 LeetCode 导入一道题，`hc gen two-sum` 让编码智能体生成它的测试用例和判题规则，`hc new` 从零生成一道题，`hc import` 把题目目录复制进来。

在列表里选一道题按 `enter`：hc 会显示题面，按模板生成 `solution.go`，并把文件路径复制到剪贴板。在旁边的编辑器里打开它，写完后按 `t` 测试、按 `s` 提交。

运行 `hc show two-sum` 可以直接进入这道题的 TUI 详情页，仅查看不会创建解答文件。需要打印 Markdown 时使用 `hc show two-sum --raw`；通过管道或重定向输出时也会打印 Markdown。

在 TUI 内，`:show two-sum`（或 `:view`）也只查看；`:open two-sum` 像 Enter 一样创建缺少的模板。`:help` 打开可搜索的 TUI 指南，`:q` 退出。按 `,` 或输入 `:settings` 打开[工作区与题目包设置页](docs/how-to-use_zh.md#设置页)，也可在其中诊断开发环境。

> [!TIP]
> 题面图片在 kitty、Ghostty 中以原图显示。在 [herdr](https://herdr.dev) 中，只要 herdr 外层的终端支持 kitty 图片协议，也会显示原图。如果在 herdr 中图片区域显示为空白，说明外层终端不支持 kitty 图片协议，请在 `hc.yaml` 中设置 `images: blocks`。详见[使用指南](docs/how-to-use_zh.md#配置)。

界面里的每个操作也都有对应的命令：

```sh
hc start two-sum -e     # 创建解答并在编辑器中打开
hc test two-sum         # 运行示例用例
hc submit two-sum       # 用全部用例判题，并记录这次提交
hc debug two-sum        # 调试第一个失败的用例（-c 4：第 4 个用例）
```

## 文档

文档目前只有英文版：

- [使用指南](docs/how-to-use_zh.md)：交互界面、全部命令、配置、调试和智能体
- [题目协议](docs/protocol_zh.md)：题目格式的规范，编写自己的题目时参考；`hc docs protocol` 可以打印完整协议（英文版）或其中一节
- [编写题目包](docs/packs_zh.md)：用 `hc pack init` 创建题目包、在 CI 中检查并发布
- [贡献指南](CONTRIBUTING.md)（英文）：开发说明，以及如何扩展新语言

## 路线图

接下来计划做的：

- 更多语言：C、Rust；
- 题目包，以及官方维护的 LeetCode 题库；
- 题目笔记，以及只给提示、绝不直接给答案的 AI 辅导；
- 开放的题目商店。

进度见 [Milestones](https://github.com/MorePeanuts/handcoding/milestones)。

## 参与贡献

欢迎在 [Issues](https://github.com/MorePeanuts/handcoding/issues) 中报告问题或提出建议。构建和测试方法见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 许可证

[MIT](LICENSE)
