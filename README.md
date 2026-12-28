<p align="center"><img src="AppIcon.png" width="120" alt="白色鼠标两侧各有一支方向相反的箭头"></p>
<h1 align="center">WheelFlip · 反转滚轮</h1>
<p align="center">鼠标滚轮反向，触控板保持原来的方向。</p>

## 在 Mac 上使用

1. [下载 Apple 芯片版](https://github.com/JasonWusj/WheelFlip/releases/download/v1.0/WheelFlip-1.0-arm64.zip)（macOS 13 或更高版本），解压后把「反转滚轮」拖到「应用程序」。
2. 退出其他正在反转滚轮的工具，打开「反转滚轮」。
3. 在「系统设置 → 隐私与安全性 → 辅助功能」中允许「反转滚轮」。点菜单栏的鼠标图标，看到「已反转鼠标滚轮」就可以用了。

想恢复原方向时，在菜单栏里退出应用即可。应用不会修改系统的「自然滚动」设置。

## 支持哪些鼠标

WheelFlip 按滚动信号区分设备。普通滚轮通常按格滚动，应用会同时反转横向和纵向。触控板、部分高精度鼠标和开启平滑滚动的驱动会发送连续信号，应用会原样放行。

## 从源码构建

下载版使用本地签名，未经 Apple 公证。也可以安装 Xcode 命令行工具后，在项目目录中运行以下命令。

```sh
./build.sh
open "build/反转滚轮.app"
```
