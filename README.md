# nix-config

个人 Arch Linux 配置。[packages.nix](packages.nix) 保存原生软件包名，[home.nix](home.nix) 是独立的 Home Manager 用户配置。凭据、代理地址和机器运行记录留在本机。

## 初始化 Nix

在已更新的基础 Arch 上准备 Git、网络和必要的代理。检查脚本后使用普通用户运行。

```bash
git clone https://github.com/juezhong/nix-config.git
cd nix-config
./bootstrap
```

脚本同步指定版本的 [nix-rehome](https://github.com/juezhong/nix-rehome) 并创建仓库内的相对链接，不修改 PATH。按需引导安装 Nix，使用系统后台服务检查 Store，并验证基础求值。安装与服务启用会分别询问。初始化不会安装清单中的应用，也不会激活个人配置。

## 独立使用

已有 Nix 可跳过 bootstrap。用 `nix-instantiate --eval --strict --json packages.nix` 查看软件清单。用独立 Home Manager 构建个人配置前，核对登录用户、主目录和兼容基线。运行 `home-manager -f "$PWD/home.nix" build` 只构建，不激活。

## 清理残留

仅当已卸载 Nix 且 /nix 为空或只剩废弃的 var 时才考虑 `./cleanup`。确认后永久删除 /nix/var 并移除空的 /nix，不备份。回车取消。不要用它修复正在使用的安装。

## 初装实验机重置

仅在独占的 Arch 初装实验机运行 `./cleanup --reset`。先退出 Nix 任务。确认一次后关闭开机监听和后台服务、卸载 pacman 的 nix 包、永久清除 /nix/var 并移除空 Store。已有软件、挂载或自定义链接时停止。无备份，操作中断可能只完成一部分。保留构建账号、依赖、缓存和个人配置。重装用 `./bootstrap`。

## 许可

[GNU GPL 第 2 版或后续版本](LICENSE)（GPL-2.0-or-later）。
