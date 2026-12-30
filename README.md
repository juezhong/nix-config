# nix-config

从基础 Arch 重建个人环境。普通克隆即可，无子模块。旧 dotfiles 保持独立。只提交公开配置，凭据、代理地址和运行历史留在本机。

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

## 可选辅助

若单独安装了 [nix-rehome](https://github.com/juezhong/nix-rehome)，可用 `nix-rehome init` 引导安装 Nix，或用 `nix-rehome plan packages.nix` 对比软件清单。移除该工具不会影响上述标准入口。

## 许可

[GNU GPL 第 2 版或后续版本](LICENSE)（GPL-2.0-or-later）。
