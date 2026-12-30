# nix-config

在已更新的基础 Arch 上，用普通用户准备 Git、网络和必要的代理。检查 GitHub、Arch 镜像与 Nix 下载源，注意守护进程可能需要独立代理。凭据和本机历史留在本机。

## 从这里开始

```bash
git clone https://github.com/juezhong/nix-config.git
cd nix-config
./bootstrap
```

使用可信仓库，勿用 sudo 启动整个脚本。已克隆过就直接运行最后一行。

- 每次准备固定版本的子模块并在仓库根目录创建相对链接 `./nix-rehome`。保留已有同名文件，不改 PATH。已有 Nix 时只检查版本和基础求值。
- 缺少 Nix 时调用 `./nix-rehome init`。如发现已有安装痕迹会停止，不自动清理。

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

## 可选清理

仅用于已卸载 Nix、/nix 为空或只剩 var 的 Arch 主机。普通用户单独执行 `./cleanup`，核对清单后只需确认一次（输入 `y` 或 `Y` 继续，回车默认取消）。确认后永久删除 /nix/var（包括旧数据库和历史），再移除空的 /nix。不备份，不卸载软件，不动个人文件或 /etc/nix。发现其他内容、挂载或运行中的 daemon 时停止。确认清理成功后再执行 `./bootstrap`。
