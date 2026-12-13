<div align="center">

# 桌面歌词浮层

把当前播放的歌词固定在桌面上的 macOS 菜单栏小工具：可拖动、可锁定、点击穿透。

简体中文 · [English](README.en.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

[![License: PolyForm NC](https://img.shields.io/badge/License-PolyForm%20NC-orange.svg)](LICENSE)
![Platform](https://img.shields.io/badge/macOS%2013%2B-Apple%20Silicon-lightgrey)
[![Latest release](https://img.shields.io/github/v/release/lidegejingHk/desktop-lyric-overlay?label=release&display_name=tag)](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest)

</div>

---

## 兼容性

目前仅兼容网易云音乐 macOS 客户端；其他音乐客户端暂不支持。需要 Apple Silicon（arm64）与 macOS 13 及以上。

## 安装

1. 到 [Releases](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest) 下载最新的 `DesktopLyricOverlay-*-macos-arm64.zip`，解压后把「桌面歌词浮层.app」拖进「应用程序」。也可以直接访问[下载页](https://desktop-lyric-overlay.pages.dev/)。
2. 首次打开被系统拦下时，在「系统设置 → 隐私与安全性」选择“仍要打开”。
3. 按提示在「系统设置 → 隐私与安全性 → 辅助功能」允许“桌面歌词浮层”，然后重启 App。

校验：`shasum -a 256 DesktopLyricOverlay-*.zip`，结果应与[下载页](https://desktop-lyric-overlay.pages.dev/)显示的一致。

## 更新与迁移

- 菜单栏「检查更新…」即可安装新版本，辅助功能授权跨版本保留。
- 0.5.x 及更早的旧名称版本不会自动升级：请卸载旧 App，安装本版本后重新授权一次。
- build 2/3/4 等旧测试构建也不会自动升级到 build 1：请卸载旧 App，安装本版本后重新授权一次。

## 安全与免责

- 读取客户端本地播放状态（文件只读，在内存中解析）；播放控制仅在用户点击时通过客户端「控制」菜单执行；不登录、不读取账号 Cookie，不注入客户端、不在播放器窗口盲点击，不绕过 VIP/DRM；歌词只在内存中缓存。
- 播放状态不写入磁盘；歌词请求仅向 music.163.com 发送歌曲 ID；每日检查更新只请求 appcast；无账号、无 Cookie、无遥测。
- 本项目是独立第三方、源码可见的工具，与任何音乐平台官方均无关联；免费、非商业、无广告、无内购。
- App 按现状提供，不提供任何明示或暗示的担保（详见 PolyForm Noncommercial 1.0.0）。
- 源码供学习与参考；请勿用于绕过付费/DRM、批量抓取、侵犯版权或违反第三方服务条款的场景。使用本工具需遵守你所用音乐客户端的服务协议。

## 致谢与本地读取

- 播放状态格式与密钥参考：[CloudLyrics-for-macOS](https://github.com/hellomyonly55/CloudLyrics-for-macOS)。本项目未复制其源码，完整 MIT 声明见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。
- 本地读取需要缓存密钥，密钥不随仓库分发。可在 `~/Library/Application Support/DesktopLyricOverlay/config.json` 中提供：

```json
{
  "localReader": true,
  "cacheKeyHex": "<32 位十六进制密钥>"
}
```

也可以设置环境变量 `DESKTOP_LYRIC_OVERLAY_KEY`（32 位十六进制）。修改后重启 App 生效。

- 未提供密钥，或设置 `"localReader": false` / `DESKTOP_LYRIC_OVERLAY_DISABLE_LOCAL_READER=1` 时，App 不读取本地缓存，只使用辅助功能；歌词功能不可用。
- 本项目采用 PolyForm Noncommercial 1.0.0；正式分发前请自行完成法律/合规评估。本仓库不提供法律意见。

## 与 CloudLyrics 的区别

本项目不是 CloudLyrics 的 fork，也没有复制其源码；只参考了本地播放状态 `lastPlaying` 的格式和密钥。两者实现方式不同：

<table width="100%">
<thead>
<tr><th width="20%">维度</th><th>对比<img width="420" height="1" alt="" src="assets/spacer.png"></th></tr>
</thead>
<tbody>
<tr><td>架构</td><td><strong>本项目</strong>：Rust 引擎 + Swift/AppKit 宿主，双进程 JSON 行协议<br><strong>CloudLyrics</strong>：Swift 6 单进程，SwiftUI/AppKit</td></tr>
<tr><td>支持播放器</td><td><strong>本项目</strong>：仅网易云 macOS<br><strong>CloudLyrics</strong>：网易云 + 酷狗</td></tr>
<tr><td>本地读取</td><td><strong>本项目</strong>：只读 <code>.log</code>，用辅助功能「控制」菜单交叉验证<br><strong>CloudLyrics</strong>：<code>.log</code> + <code>.ldb</code>，读取 <code>playingList</code>，使用 MediaRemote/CoreAudio</td></tr>
<tr><td>歌词</td><td><strong>本项目</strong>：网易云接口，只缓存最后一首在内存<br><strong>CloudLyrics</strong>：网易云 + LRCLIB，酷狗本地 KRC/LRC，磁盘缓存</td></tr>
<tr><td>界面</td><td><strong>本项目</strong>：桌面 NSPanel 浮层：可锁定、点击穿透、所有 Space<br><strong>CloudLyrics</strong>：菜单栏歌词窗口：单/双行、翻译</td></tr>
<tr><td>平台</td><td><strong>本项目</strong>：Apple Silicon，macOS 13+<br><strong>CloudLyrics</strong>：Universal，macOS 14+</td></tr>
<tr><td>密钥</td><td><strong>本项目</strong>：运行时 config/env，缺失时仅辅助功能<br><strong>CloudLyrics</strong>：源码中的静态 key</td></tr>
</tbody>
</table>

参考项目：<https://github.com/hellomyonly55/CloudLyrics-for-macOS>；完整第三方声明见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。

## 社区

- 项目发布与交流：[LINUX DO](https://linux.do)。

## 开发

Rust 只读本地文件、在内存中解析；Swift/AppKit 负责浮层。

```bash
cargo test && ./scripts/test-swift.sh
./scripts/build-app.sh
```

## 许可

[PolyForm Noncommercial 1.0.0](LICENSE)；商业使用需作者书面授权（以许可原文为准）。第三方声明见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。
