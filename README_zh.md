# xmake-repo（EDA）

[English](README.md) | **中文**

个人维护的 [xmake](https://xmake.io) 包仓库，主要服务于 **EDA / 硬件仿真** 方向的工具链。

日常用到的 SystemC、DPI-C 头文件之类，接进工程只要一行 `add_requires()`：不用手动找源码、不用每台机器重装一遍，版本固定得住，Linux / macOS / Windows 上编出来是一个样。

## 现有软件包

| 包名 | 协议 | 说明 |
| ---- | ---- | ---- |
| [`shuttle`](https://github.com/kpskp77/shuttle) | MIT | 面向 EDA 验证环境的类型化发布-订阅框架，C++ 和 SystemVerilog 组件共用同一套 broker、类型系统和投递语义。`backend` 配置项决定接入哪个内核：默认 `svdpi`，也可以换成 `systemc`。依赖 `weave`、`simlog`，以及 `systemc` 或 `svdpi` 之一。**实验性：**不锁定任何版本或 tag，每次安装都直接构建上游默认分支。 |
| [`simlog`](https://github.com/kpskp77/simlog) | MIT | 基于 spdlog 的仿真日志库，时间戳跟着仿真时钟走。`backend` 配置项决定时间源：默认 `svdpi`，也可以换成 `systemc`。依赖 `spdlog`、`systemc` 和 `svdpi`。 |
| [`svdpi`](https://github.com/kpskp77/svdpi) | MIT | SystemVerilog DPI-C 头文件包，写 DPI import/export 的 C/C++ 侧代码时用，和各类仿真器、Verilator 配合都可以。 |
| [`systemc`](https://systemc.org/) | Apache-2.0 | Accellera 官方的 SystemC 类库，做系统级设计、建模和验证用。静态库、动态库都能编；`SC_CPLUSPLUS` 已经替你加好了（3.x 是 C++17，2.3.x 是 C++11）。 |
| [`weave`](https://github.com/kpskp77/weave) | MIT | C++ 测试逻辑和 EDA 仿真内核之间的行为编排层，基于 C++17 及以上标准。`backend` 配置项决定接入哪个内核：默认 `svdpi`，也可以换成 `systemc`。依赖 `simlog`，以及 `systemc` 或 `svdpi` 之一。**实验性：**不锁定任何版本或 tag，每次安装都直接构建上游默认分支。 |

## 快速上手

先把仓库注册进去，全局装一次即可：

```console
$ xrepo add-repo eda git@github.com:kpskp77/xmake-repo.git
```

不想全局加的话，写进工程的 `xmake.lua` 里也一样：

```lua
add_repositories("eda git@github.com:kpskp77/xmake-repo.git")
```

更多信息参见 [xrepo 官方指南](https://xrepo.xmake.io)

## 环境要求

- xmake >= 2.8
- C++ 编译器：GCC / Clang / MSVC（建议 C++17，SystemC 3.x 需要）
- CMake：包在安装阶段要用它来编

## 协议

本仓库代码采用 MIT 协议，详见 [LICENSE](LICENSE)。各个包本身仍遵循上游项目的协议。
