<div align="center">

# Desktop Lyric Overlay

A tiny macOS menu bar utility that pins the current lyric line to your desktop — draggable, lockable, click-through.

[简体中文](README.md) · English · [日本語](README.ja.md) · [한국어](README.ko.md)

[![License: PolyForm NC](https://img.shields.io/badge/License-PolyForm%20NC-orange.svg)](LICENSE)
![Platform](https://img.shields.io/badge/macOS%2013%2B-Apple%20Silicon-lightgrey)
[![Latest release](https://img.shields.io/github/v/release/lidegejingHk/desktop-lyric-overlay?label=release&display_name=tag)](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest)

</div>

---

## Compatibility

Currently works only with the Netease Cloud Music macOS client; other music clients are not supported yet. Requires Apple Silicon (arm64) and macOS 13 or newer.

## Install

1. Download the latest `DesktopLyricOverlay-*-macos-arm64.zip` from [Releases](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest), unzip it, and drag 桌面歌词浮层.app into Applications. The [download page](https://desktop-lyric-overlay.pages.dev/) offers the same package.
2. If macOS blocks the first launch, choose “Open Anyway” under System Settings → Privacy & Security.
3. Allow “桌面歌词浮层” under System Settings → Privacy & Security → Accessibility when prompted, then relaunch the app.

Check: `shasum -a 256 DesktopLyricOverlay-*.zip` should match the value shown on the [download page](https://desktop-lyric-overlay.pages.dev/).

## Updates & migration

- Use “Check for Updates…” in the menu bar; the Accessibility grant survives upgrades.
- Releases 0.5.x and earlier (old name) do not upgrade automatically: uninstall the old app, install this version, then grant Accessibility again.
- Older test builds (build 2/3/4) also do not auto-upgrade to build 1: uninstall the old app, install this version, then grant Accessibility again.

## Safety & disclaimer

- Reads the client's local playback state (file read-only, parsed in memory); playback control runs through the client's Controls menu only when the user clicks it; no sign-in, no account cookies, no injection, no blind clicks into the player window, no bypassing VIP/DRM; lyrics are cached in memory only.
- Playback state is not written to disk; lyric requests send only the track ID to music.163.com; the daily update check requests only the appcast; no accounts, cookies, or telemetry.
- This is an independent, source-available third-party tool with no affiliation to any music platform; free, non-commercial, ad-free, and no in-app purchases.
- The app is provided as is, without warranties of any kind (see the PolyForm Noncommercial License 1.0.0).
- The source code is for learning and reference; do not use it to bypass payments/DRM, scrape at scale, infringe copyright, or violate third-party terms. Using it is subject to your agreement with the music client you use.

## Acknowledgements & local reader

- Playback-state format and key reference: [CloudLyrics-for-macOS](https://github.com/hellomyonly55/CloudLyrics-for-macOS). No source code from that project is copied; the full MIT notice is in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
- Local reading requires a cache key. The key is not distributed with this repository. Provide it in `~/Library/Application Support/DesktopLyricOverlay/config.json`:

```json
{
  "localReader": true,
  "cacheKeyHex": "<32 hex characters>"
}
```

Alternatively, set `DESKTOP_LYRIC_OVERLAY_KEY` (32 hex characters). Restart the app after changing it.

- Without a key, or with `"localReader": false` / `DESKTOP_LYRIC_OVERLAY_DISABLE_LOCAL_READER=1`, the app does not read the local cache and runs in Accessibility-only mode; lyrics are unavailable.
- Licensed under PolyForm Noncommercial 1.0.0. Complete your own legal/compliance review before redistribution. This repository does not provide legal advice.

## Differences from CloudLyrics

This project is not a fork of CloudLyrics and does not copy its source code; it only references the local `lastPlaying` playback-state format and key. The implementations differ:

<table width="100%">
<thead>
<tr><th width="20%">Dimension</th><th>Comparison<img width="420" height="1" alt="" src="assets/spacer.png"></th></tr>
</thead>
<tbody>
<tr><td>Architecture</td><td><strong>This project</strong>: Rust engine + Swift/AppKit host, two processes over JSON lines<br><strong>CloudLyrics</strong>: Swift 6 single process, SwiftUI/AppKit</td></tr>
<tr><td>Players</td><td><strong>This project</strong>: NetEase macOS only<br><strong>CloudLyrics</strong>: NetEase + KuGou</td></tr>
<tr><td>Local reading</td><td><strong>This project</strong>: <code>.log</code> only; cross-checks the Accessibility Controls menu<br><strong>CloudLyrics</strong>: <code>.log</code> + <code>.ldb</code>; reads <code>playingList</code>; MediaRemote/CoreAudio</td></tr>
<tr><td>Lyrics</td><td><strong>This project</strong>: NetEase API; only the last track cached in memory<br><strong>CloudLyrics</strong>: NetEase + LRCLIB; local KuGou KRC/LRC; disk cache</td></tr>
<tr><td>UI</td><td><strong>This project</strong>: Desktop NSPanel overlay: lock, click-through, all Spaces<br><strong>CloudLyrics</strong>: Menu-bar lyrics window: single/double line, translation</td></tr>
<tr><td>Platform</td><td><strong>This project</strong>: Apple Silicon, macOS 13+<br><strong>CloudLyrics</strong>: Universal, macOS 14+</td></tr>
<tr><td>Key</td><td><strong>This project</strong>: Runtime config/env; Accessibility-only fallback<br><strong>CloudLyrics</strong>: Static key in source</td></tr>
</tbody>
</table>

Reference project: <https://github.com/hellomyonly55/CloudLyrics-for-macOS>; full third-party notices: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Development

Rust reads local files read-only and parses them in memory; Swift/AppKit renders the overlay.

```bash
cargo test && ./scripts/test-swift.sh
./scripts/build-app.sh
```

## License

[PolyForm Noncommercial 1.0.0](LICENSE); commercial use requires the author's written permission. Third-party notices are listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
