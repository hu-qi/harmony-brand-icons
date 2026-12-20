# brand-icons

[![ohpm](https://img.shields.io/badge/ohpm-brand--icons-orange?logo=openharmony&logoColor=white)](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
[![version](https://img.shields.io/badge/version-1.0.0-blue)](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
[![license](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![HarmonyOS](https://img.shields.io/badge/HarmonyOS-26.0.0-red?logo=huawei&logoColor=white)](https://developer.harmonyos.com)
[![AtomGit](https://img.shields.io/badge/AtomGit-huqi%2Fharmony--brand--icons-blue?logo=git&logoColor=white)](https://atomgit.com/huqi/harmony-brand-icons)

Curated open-source **AI/LLM & Brand SVG Vector Icon Library** for HarmonyOS / OpenHarmony ArkUI (`.har`), extracted from `@lobehub/icons-static-svg` (MIT) and `simple-icons` (CC0-1.0) and normalized for ArkUI `Image().fillColor(...)` tinting.

> Why this package? In HarmonyOS ArkUI, `Image().fillColor(...)` only tints SVG `fill` attributes — icons authored with `stroke="currentColor"` render solid black on real devices. Every SVG in `brand-icons` is pre-normalized to pure filled `<path fill="#000000">` shapes (zero `stroke`).

## Features

- **34 Curated Monochrome Brand & AI Vector SVGs**:
  - **12 AI & LLM**: OpenAI, Claude, Gemini, DeepSeek, Cursor, GitHub Copilot, Perplexity, Midjourney, Kimi, Qwen, Doubao, Grok
  - **22 Global & Ecosystem Brands**: Huawei, WeChat, Alipay, Apple, iCloud+, Google, Netflix, Spotify, YouTube, Bilibili, Notion, Figma, GitHub, Vercel, Linear, Raycast, Discord, 1Password, Dropbox, PlayStation, Steam, Duolingo
- **Keyword Auto-Matching**: `matchBrandIconByName("Claude Pro")` automatically resolves the Claude icon + official brand color `#D97757`.
- **Drop-in `BrandBadge` Component**: Squircle badge supporting brand SVG + automatic brand color or custom monogram fallback.
- **Zero Dependencies & Tiny Footprint**: Pure ArkTS + compact SVG vector resources.

## Installation

> **Status:** `1.0.0` has been submitted to OHPM and is currently **in review**. It is not yet resolvable from the registry — `ohpm install brand-icons` returns 404 until the review passes.

```bash
ohpm install brand-icons
# 或简写
ohpm i brand-icons
```

Until then, reference the HAR directly from a local path or from the built `library/build/default/outputs/default/library.har`:

```json5
{
  "dependencies": {
    "brand-icons": "file:../harmony-brand-icons/library/build/default/outputs/default/library.har"
  }
}
```

## Quick Start

### 1. Drop-in `BrandBadge` Component

```ets
import { BrandBadge } from 'brand-icons';

@Entry
@Component
struct DemoPage {
  build() {
    Row({ space: 12 }) {
      BrandBadge({ iconId: 'claude', fallbackName: 'Claude Pro' })
      BrandBadge({ fallbackName: 'ChatGPT Plus' }) // auto-matches OpenAI + #10A37F
      BrandBadge({ fallbackName: 'Local Gym', badgeColor: '#1C1917' }) // falls back to "L"
    }
  }
}
```

### 2. Programmatic Registry & Direct SVG Tinting

```ets
import { BRAND_ICONS, BrandIconEntry, findBrandIcon, getBrandIconsByGroup, matchBrandIconByName } from 'brand-icons';

const aiIcons: Array<BrandIconEntry> = getBrandIconsByGroup('ai');
const matched: BrandIconEntry | null = matchBrandIconByName('DeepSeek API');

if (matched !== null) {
  Image(matched.res)
    .width(24)
    .height(24)
    .fillColor(matched.brandColor)
}
```

## API Reference

| 名称 | 类型 | 说明 |
|---|---|---|
| `BRAND_ICONS` | `Array<BrandIconEntry>` | 全量 34 个图标列表 |
| `findBrandIcon(iconId)` | `BrandIconEntry \| null` | 按 ID 精确查找（如 `"openai"`、`"claude"`） |
| `matchBrandIconByName(name)` | `BrandIconEntry \| null` | 关键词模糊匹配（如 `"ChatGPT"`、`"微信"`） |
| `getBrandIconsByGroup(group)` | `Array<BrandIconEntry>` | 按分组筛选：`'ai'` 或 `'brand'` |
| `BrandBadge` | `@Component` | 方形徽章组件，支持 `iconId`、`fallbackName`、`badgeColor`、`boxSize`、`cornerRadius`、`iconTint` |

## Links

- 📦 ohpm 包：[ohpm.openharmony.cn](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
- 🏠 源码仓库：[atomgit.com/huqi/harmony-brand-icons](https://atomgit.com/huqi/harmony-brand-icons)
- 📝 更新日志：[CHANGELOG.md](CHANGELOG.md)
- 🇨🇳 中文文档：[README_CN.md](README_CN.md)

## License & Attributions

Released under the [MIT License](LICENSE). See [NOTICE](NOTICE) for upstream open-source icon attributions (`@lobehub/icons-static-svg` MIT and `simple-icons` CC0-1.0).
