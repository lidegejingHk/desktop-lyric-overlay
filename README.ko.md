<div align="center">

# 桌面歌词浮层 (Desktop Lyric Overlay)

재생 중인 가사 한 줄을 데스크톱에 고정하는 macOS 메뉴 막대 유틸리티. 드래그·잠금·클릭 통과를 지원합니다.

[简体中文](README.md) · [English](README.en.md) · [日本語](README.ja.md) · 한국어

[![License: PolyForm NC](https://img.shields.io/badge/License-PolyForm%20NC-orange.svg)](LICENSE)
![Platform](https://img.shields.io/badge/macOS%2013%2B-Apple%20Silicon-lightgrey)
[![Latest release](https://img.shields.io/github/v/release/lidegejingHk/desktop-lyric-overlay?label=release&display_name=tag)](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest)

</div>

---

## 호환성

현재 网易云音乐의 macOS 클라이언트와만 호환됩니다. 다른 음악 클라이언트는 아직 지원하지 않습니다. Apple Silicon(arm64)과 macOS 13 이상이 필요합니다.

## 설치

1. [Releases](https://github.com/lidegejingHk/desktop-lyric-overlay/releases/latest)에서 최신 `DesktopLyricOverlay-*-macos-arm64.zip`을 내려받아 압축을 풀고 「桌面歌词浮层.app」을 응용 프로그램 폴더로 옮깁니다. 같은 패키지는 [다운로드 페이지](https://desktop-lyric-overlay.pages.dev/)에서도 받을 수 있습니다.
2. 첫 실행이 macOS에 의해 차단되면 시스템 설정 → 개인정보 보호 및 보안에서 "확인 없이 열기"를 선택합니다.
3. 손쉬운 사용 권한을 요청하면 시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용에서 "桌面歌词浮层"를 허용한 뒤 앱을 다시 실행합니다.

확인: `shasum -a 256 DesktopLyricOverlay-*.zip` 결과가 [다운로드 페이지](https://desktop-lyric-overlay.pages.dev/)의 표시와 일치해야 합니다.

## 업데이트 및 마이그레이션

- 메뉴 막대의 「업데이트 확인…」으로 새 버전을 설치할 수 있으며, 손쉬운 사용 권한은 업그레이드 후에도 유지됩니다.
- 0.5.x 이하(이전 이름)는 자동 업그레이드되지 않습니다. 이전 앱을 삭제하고 이 버전을 설치한 뒤 손쉬운 사용 권한을 다시 부여하세요.
- build 2/3/4 등 이전 테스트 빌드도 build 1로 자동 업그레이드되지 않습니다. 이전 앱을 삭제하고 이 버전을 설치한 뒤 손쉬운 사용 권한을 다시 부여하세요.

## 안전 및 면책

- 클라이언트의 로컬 재생 상태를 읽습니다(파일은 읽기 전용, 메모리에서 파싱). 재생 제어는 사용자가 클릭할 때만 클라이언트의 '제어' 메뉴를 통해 실행합니다. 로그인·계정 쿠키 읽기, 클라이언트 주입, 플레이어 창 무작위 클릭, VIP/DRM 우회를 하지 않습니다. 가사는 메모리에만 캐시합니다.
- 재생 상태는 디스크에 기록되지 않습니다. 가사 요청은 music.163.com에 곡 ID만 전송하며, 매일 업데이트 확인은 appcast만 요청합니다. 계정·쿠키·텔레메트리는 없습니다.
- 이 프로젝트는 독립적인 소스 공개 서드파티 도구이며 어떤 음악 플랫폼과도 제휴하지 않습니다. 무료·비상업·광고 없음·인앱 결제 없음입니다.
- 앱은 있는 그대로 제공되며 명시적·묵시적 보증을 하지 않습니다(PolyForm Noncommercial License 1.0.0 참조).
- 소스 코드는 학습·참고용입니다. 결제/DRM 우회, 대규모 스크래핑, 저작권 침해, 제3자 약관 위반에 사용하지 마세요. 사용에는 사용 중인 음악 클라이언트의 계약이 적용됩니다.

## 감사 및 로컬 읽기

- 재생 상태 형식과 키 참고: [CloudLyrics-for-macOS](https://github.com/hellomyonly55/CloudLyrics-for-macOS). 이 프로젝트는 해당 프로젝트의 소스 코드를 복사하지 않았습니다. 전체 MIT 고지는 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)를 참고하세요.
- 로컬 읽기에는 캐시 키가 필요합니다. 키는 저장소에 포함되지 않습니다. `~/Library/Application Support/DesktopLyricOverlay/config.json`에 설정하세요:

```json
{
  "localReader": true,
  "cacheKeyHex": "<32자리 16진수 키>"
}
```

또는 환경 변수 `DESKTOP_LYRIC_OVERLAY_KEY`(32자리 16진수)를 설정합니다. 변경 후 앱을 다시 실행하세요.

- 키가 없거나 `"localReader": false` / `DESKTOP_LYRIC_OVERLAY_DISABLE_LOCAL_READER=1`인 경우 로컬 캐시를 읽지 않고 손쉬운 사용만으로 동작합니다. 가사 기능은 사용할 수 없습니다.
- PolyForm Noncommercial 1.0.0입니다. 재배포 전에 직접 법률/컴플라이언스 검토를 완료하세요. 이 저장소는 법률 자문을 제공하지 않습니다.

## CloudLyrics와의 차이

이 프로젝트는 CloudLyrics의 fork가 아니며 소스 코드를 복사하지 않았습니다. 참고한 것은 로컬 재생 상태 `lastPlaying`의 형식과 키뿐입니다. 구현 방식은 다음과 같이 다릅니다:

<table width="100%">
<thead>
<tr><th width="20%">항목</th><th>비교<img width="420" height="1" alt="" src="assets/spacer.png"></th></tr>
</thead>
<tbody>
<tr><td>아키텍처</td><td><strong>이 프로젝트</strong>: Rust 엔진 + Swift/AppKit 호스트, JSON 라인으로 통신하는 2개 프로세스<br><strong>CloudLyrics</strong>: Swift 6 단일 프로세스, SwiftUI/AppKit</td></tr>
<tr><td>지원 플레이어</td><td><strong>이 프로젝트</strong>: 网易云 macOS만<br><strong>CloudLyrics</strong>: 网易云 + 酷狗</td></tr>
<tr><td>로컬 읽기</td><td><strong>이 프로젝트</strong>: <code>.log</code>만 읽고 손쉬운 사용 '제어' 메뉴로 교차 확인<br><strong>CloudLyrics</strong>: <code>.log</code> + <code>.ldb</code>, <code>playingList</code> 읽기, MediaRemote/CoreAudio 사용</td></tr>
<tr><td>가사</td><td><strong>이 프로젝트</strong>: 网易云 API, 마지막 1곡만 메모리 캐시<br><strong>CloudLyrics</strong>: 网易云 + LRCLIB, 酷狗 로컬 KRC/LRC, 디스크 캐시</td></tr>
<tr><td>UI</td><td><strong>이 프로젝트</strong>: 데스크톱 NSPanel 오버레이: 잠금, 클릭 통과, 모든 Space<br><strong>CloudLyrics</strong>: 메뉴 막대 가사 창: 1/2줄, 번역</td></tr>
<tr><td>플랫폼</td><td><strong>이 프로젝트</strong>: Apple Silicon, macOS 13+<br><strong>CloudLyrics</strong>: Universal, macOS 14+</td></tr>
<tr><td>키</td><td><strong>이 프로젝트</strong>: 실행 시 config/env, 없으면 손쉬운 사용만<br><strong>CloudLyrics</strong>: 소스의 정적 키</td></tr>
</tbody>
</table>

참고 프로젝트: <https://github.com/hellomyonly55/CloudLyrics-for-macOS>; 전체 제3자 고지: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## 개발

Rust가 로컬 파일을 읽기 전용으로 읽고 메모리에서 파싱하며, Swift/AppKit이 오버레이를 렌더링합니다.

```bash
cargo test && ./scripts/test-swift.sh
./scripts/build-app.sh
```

## 라이선스

[PolyForm Noncommercial 1.0.0](LICENSE). 상업적 사용은 저자의 서면 허가가 필요합니다. 서드파티 고지는 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)를 참고하세요.
