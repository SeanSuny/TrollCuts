# TrollCuts（中文精简版）

基于 [udevsharold/TrollCuts](https://github.com/udevsharold/TrollCuts) 魔改的中文精简版，只保留两个常用动作，并全部汉化。

它借助 [巨魔（TrollStore）](https://github.com/opa334/TrollStore) 为二进制注入任意权限（arbitrary entitlements）的能力，调用沙盒 App 无法使用的系统级接口。

## 功能

在「快捷指令」的添加操作面板中搜索即可找到：

- **锁定屏幕** —— 立即锁定设备屏幕，走 `MCProfileConnection.lockDevice()`，可用于个人自动化实现条件触发自动锁屏
- **重启设备** —— 重启系统，走 `FBSSystemService.reboot()`

两个动作来源显示为「TrollCuts」（App 显示名）。快捷指令里的动作名、描述、报错均已汉化。

> 注意：`重启设备` 会真正重启系统，未保存的状态会丢失，接入自动化时别设成容易误触发的条件。

## 要求

- iOS 16.0 及以上（需要 AppIntent 框架）
- 已安装[巨魔（TrollStore）](https://github.com/opa334/TrollStore)

当前版本：**1.2**（Bundle ID：`com.udevs.LockReboot`）。这是一个独立 App，不会覆盖原版 TrollCuts。

## 安装

1. 到本仓库 [Releases](../../releases) 页面下载最新的 `TrollCuts-v<版本号>.tipa`（如 `TrollCuts-v1.2.tipa`）
2. 用巨魔（TrollStore）打开该文件并安装
3. 打开「快捷指令」→ 添加操作 → 搜索「锁定屏幕」或「重启设备」

> 装完建议在巨魔设置里安装**持久化助手（Persistence Helper）**，否则图标缓存重载后 App 可能失效。

## 说明

原版 TrollCuts 内置 15 个动作（重启、Respring、备份、定位模拟、铃声、亮度等），本分支已删除其余动作，只保留锁定屏幕和重启设备，并精简了 `entitlements.plist` 权限。

底层共享的 C/ObjC 文件（TSUtil、TCUtil 等）予以保留 —— 它们不产生快捷指令动作，删除反而要改动桥接头，风险大于收益。

> 提醒：本项目通过绕过官方签名机制实现，操作有风险。升级到 iOS 17.0.1 及以上后巨魔与本项目会一起失效，且不可恢复。

## 致谢

- [TrollStore](https://github.com/opa334/TrollStore) —— 本仓库部分代码来自该项目
- [udevsharold/TrollCuts](https://github.com/udevsharold/TrollCuts) —— 原版项目
- [@asdfugil](https://gist.github.com/asdfugil/e7b2fd92d8956716c46df54d4b1043e6)、[PureKFD](https://github.com/PureKFD/PureKFD) —— `userspacereboot.c`
- [locsim](https://github.com/udevsharold/locsim)

## 许可证

来自其他仓库的代码遵循其各自许可证，其余部分随意使用。
