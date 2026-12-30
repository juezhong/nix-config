# nix-config

在已更新的基础 Arch 上，用普通用户准备 Git、网络和必要的代理。检查 GitHub、Arch 镜像与 Nix 下载源，注意守护进程可能需要独立代理。凭据和本机历史留在本机。

## 从这里开始

```bash
git clone https://github.com/juezhong/nix-config.git
cd nix-config
./bootstrap
```

使用可信仓库，勿用 sudo 启动整个脚本。已克隆过就直接运行最后一行。

- 已有 Nix 时只检查版本与基础求值，不访问子模块。检查失败会停止，不重装。
- 未找到 Nix 时自动初始化或同步可选的 [nix-rehome](https://github.com/juezhong/nix-rehome) 子模块到本仓库指定的提交，再运行它的 init。安装软件和启用服务会逐项询问。下载失败时检查网络，修复后重跑即可。

这一步不安装 Home Manager、清单中的应用或激活个人配置。基础求值通过不保证下载、构建或服务可用。已自行准备好 Nix 时也可跳过 bootstrap，直接用下面的标准命令。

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
