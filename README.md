# nix-config

个人 Arch 软件清单从 [packages.nix](packages.nix) 开始。这里只提交可以公开的设置，密钥、代理凭据和机器运行记录留在本机。

## 从基础 Arch 开始

先准备 Git、可用的网络和必要的代理。使用普通用户，检查工具源码后再确认安装。

```bash
git clone --recurse-submodules https://github.com/juezhong/nix-config.git
cd nix-config
./nix-rehome init
./nix-rehome plan packages.nix
```

[工具](https://github.com/juezhong/nix-rehome)由 Git 子模块固定到具体提交。若已普通克隆，执行 `git submodule update --init --recursive`。init 只处理 Nix 前置条件，plan 只查看清单差异。尚未接入 Home Manager 或自动安装清单中的软件。

## 许可

[GNU GPL 第 2 版](LICENSE)（可选第 2 版或自由软件基金会发布的任何后续版本，GPL-2.0-or-later）。
