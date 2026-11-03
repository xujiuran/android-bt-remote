# Bluetooth HID Remote for Android

[![Stars](https://img.shields.io/github/stars/jqssun/android-bt-remote?label=stars&logo=GitHub)](https://github.com/jqssun/android-bt-remote)
[![GitHub](https://img.shields.io/github/downloads/jqssun/android-bt-remote/total?label=GitHub&logo=GitHub)](https://github.com/jqssun/android-bt-remote/releases)
[![license](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![build](https://img.shields.io/github/actions/workflow/status/jqssun/android-bt-remote/apk.yml?label=build)](https://github.com/jqssun/android-bt-remote/actions/workflows/apk.yml)
[![release](https://img.shields.io/github/v/release/jqssun/android-bt-remote)](https://github.com/jqssun/android-bt-remote/releases)

**Remote** turns any Android device into a Bluetooth (Classic) HID keyboard, mouse, and trackpad designed for all platforms that accept generic Bluetooth input. 

It is built on top of the original [BT Remote designed for Android TV](https://gitlab.com/Atharok/BtRemote) but instead made to work with macOS, iOS (+ iPadOS), Windows, Android, ChromeOS, Linux (+ SteamOS) as well as all other platforms that support Bluetooth input devices.

Unlike network remote-control tools, this does not require a companion application on the target. The Android device presents itself as a generic Bluetooth Human Interface Device (HID) and sends HID-compliant keyboard reports, media controls, and mouse input directly over Bluetooth.

[<img height="48" alt="Get it on Google Play" src="https://jqssun.github.io/images/badges/google-play-store.svg">](https://play.google.com/store/apps/details?id=io.github.jqssun.btremote)
[<img height="48" alt="Get it on F-Droid" src="https://jqssun.github.io/images/badges/fdroid.svg">](https://f-droid.org/packages/io.github.jqssun.btremote)
[<img height="48" alt="Get it on GitHub" src="https://jqssun.github.io/images/badges/github.svg">](https://github.com/jqssun/android-bt-remote/releases/latest)

<video loop src='https://github.com/user-attachments/assets/9bddf132-a861-4693-b408-2539646b7e8b' alt="demo" width="1200" style="display: block; margin: auto;"></video>

## Compatibility

- HID device (controller): Android 9.0+ with Bluetooth
- HID host (target): 
    - Android 4 and later
    - Android TV, Google TV, and Fire OS
    - ChromeOS
    - iOS 13 (iPadOS 13) and later
    - iOS 4 and later (keyboard only)
    - tvOS 9.2 and later
    - Mac OS X 10.3 and later
    - Linux kernel 2.6 and later
    - SteamOS
    - Windows XP Service Pack 2 and later

## Features & Enhancements (新功能特性)

- **Physical Remote Skins (实体遥控器高仿皮肤)**
  - 🍎 **Apple TV 铝合金质感机身**: 阳极氧化铝拉丝机身、一体化 Clickpad 环形触控板与中心凹陷按键、双侧胶囊音量键。
  - 📺 **小米极简黑曜石机身**: 磨砂深空灰材质、红色电源键、经典圆环方向轮与标志性三键排布（返回 `←`、主页 `⌂`、菜单 `≡`）。
- **Jog-Wheel 旋钮手势**: 支持外环顺时针/逆时针旋转滑动，实现类似 iPod / 实体遥控器滚轮的高精度快进/快退/音量调节。
- **Air Mouse 体感飞鼠**: 搭载赛博科技感霓虹准心雷达 HUD，支持按住瞄准 (Hold-to-Aim)、常开锁定、灵敏度切换与双键及侧边滚轮。
- **Clipboard Text Injector (飞速打字)**: 一键读取手机剪贴板内容，批量模拟 HID 键盘极速敲入电视或电脑，免去电视端逐字选拼音的痛苦。
- **Notification Remote (通知栏微型遥控条)**: 锁屏和下拉通知栏常驻播放/暂停、快进快退与音量控制，无需反复切回应用。
- **Hardware Volume Intercept (物理音量键映射)**: 直接接管手机侧边实体音量键，操作目标设备音量。

## Implementation

**Remote** registers with Android's `BluetoothHidDevice` profile and sends HID reports for keyboard, mouse, and remote control actions. This build uses the upstream project as a submodule in [`src`](src) with additional modifications in [`patches`](patches).

```shell
git submodule update --init --recursive
./build.sh
cd src
./gradlew assembleDefaultDebug
```

Check out the [CI](.github/workflows/apk.yml) for more details on reproducible builds.

## Credits

- [Atharok](https://gitlab.com/Atharok/BtRemote) for the original BT Remote
