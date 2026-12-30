# nix-config

在基础 Arch 上重建个人环境。使用普通用户，先准备 Git、网络和必要的代理。检查 GitHub、Arch 镜像和 Nix 下载源，注意守护进程可能需要独立代理。凭据和本机历史留在本机。

## 新机器，想用工具引导安装

```bash
git clone --recurse-submodules https://github.com/juezhong/nix-config.git
cd nix-config
./bootstrap
```

这一条克隆命令同时取回固定版本的 [nix-rehome](https://github.com/juezhong/nix-rehome)。先检查脚本，勿用 sudo 启动。若已有 Nix，入口只检查版本与基础求值，失败时停止，不重装。若找不到 Nix，入口调用工具的 init，在已更新的 Arch 上逐项询问是否安装 Nix、启用 daemon socket。基础求值通过不保证下载、构建或服务可用。

## 已有 Nix，或想自行安装

```bash
git clone https://github.com/juezhong/nix-config.git
cd nix-config
./bootstrap
```

普通克隆不需要工具。若两者都没有，脚本只给出提示并退出。可以自行安装 Nix，或在现有仓库中补取工具，无需重新克隆。

```bash
git submodule update --init -- tools/nix-rehome
./bootstrap
```

拉取主仓库变更后，需要同步工具时也用上面的第一条命令。它使用主仓库记录的提交。安装 Nix 后可选用 `./tools/nix-rehome/nix-rehome plan packages.nix` 检查清单差异。

初始化到此为止。它不安装 Home Manager 或清单中的应用，也不激活个人配置。

## 软件清单

先准备好网络和需要的代理，检查 Git、Arch 镜像与 Nix 下载源。普通用户安装好 Nix 后，在仓库根目录运行

```bash
nix-instantiate --eval --strict --json packages.nix
pacman -Qq
```

第一条显示想用的软件，第二条列出本机已安装的包。由 pacman 安装日常软件，清单不锁版本。

## 用户配置

使用已安装并配置好匹配渠道的独立 Home Manager。在目标普通用户的登录环境运行

```bash
home-manager -f "$PWD/home.nix" build
```

检查构建结果、现有链接和默认配置影响后，若决定激活，再运行 `home-manager -f "$PWD/home.nix" switch`。勿用 sudo。该入口读取 USER 和 HOME，适用于非 Flake 模式。25.05 是初始兼容基线，首次激活前核对，之后不要随升级随意改动。

目前不接管编辑器文件，不安装清单中的软件。日后按需添加配置，项目依赖留在各项目。Arch 的系统文件需另行授权激活，构建成功不会自动写入 /etc。

## 许可

[GNU GPL 第 2 版或后续版本](LICENSE)（GPL-2.0-or-later）。
