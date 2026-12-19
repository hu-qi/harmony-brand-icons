# @huqi/brand-icons

Curated open-source **AI/LLM & Brand SVG Vector Icon Library** for HarmonyOS / OpenHarmony ArkUI (`.har`), extracted from `@lobehub/icons-static-svg` (MIT) and `simple-icons` (CC0-1.0) and normalized for ArkUI `Image().fillColor(...)` tinting.

> Why this package? In HarmonyOS ArkUI, `Image().fillColor(...)` only tints SVG `fill` attributes—icons authored with `stroke="currentColor"` render solid black on real devices. Every SVG in `@huqi/brand-icons` is pre-normalized to pure filled `<path fill="#000000">` shapes (zero `stroke`).

## Features

- **34 Curated Monochrome Brand & AI Vector SVGs**:
  - **12 AI & LLM**: OpenAI, Claude, Gemini, DeepSeek, Cursor, GitHub Copilot, Perplexity, Midjourney, Kimi, Qwen, Doubao, Grok
  - **22 Global & Ecosystem Brands**: Huawei, WeChat, Alipay, Apple, iCloud+, Google, Netflix, Spotify, YouTube, Bilibili, Notion, Figma, GitHub, Vercel, Linear, Raycast, Discord, 1Password, Dropbox, PlayStation, Steam, Duolingo
- **Keyword Auto-Matching**: `matchBrandIconByName("Claude Pro")` automatically resolves the Claude icon + official brand color `#D97757`.
- **Drop-in `BrandBadge` Component**: Squircle badge supporting brand SVG + automatic brand color or custom monogram fallback.
- **Zero Dependencies & Tiny Footprint**: Pure ArkTS + compact SVG vector resources.

## Installation

```bash
ohpm install brand-icons
# 或简写
ohpm i brand-icons
```

## Quick Start

### 1. Drop-in `BrandBadge` Component

```ets
import { BrandBadge } from '@huqi/brand-icons';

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
import { BRAND_ICONS, BrandIconEntry, findBrandIcon, getBrandIconsByGroup, matchBrandIconByName } from '@huqi/brand-icons';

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

- `BRAND_ICONS: Array<BrandIconEntry>` — Full list of 34 normalized icons.
- `findBrandIcon(iconId: string): BrandIconEntry | null` — Exact lookup by ID (`"openai"`, `"claude"`, `"netflix"`, etc.).
- `matchBrandIconByName(name: string): BrandIconEntry | null` — Case-insensitive keyword lookup (`"ChatGPT"`, `"微信"`, `"Cloud Drive"`, etc.).
- `getBrandIconsByGroup(group: 'ai' | 'brand'): Array<BrandIconEntry>` — Filter AI/LLM vs. general brands.
- `BrandBadge` — ArkUI `@Component` with `iconId`, `fallbackName`, `badgeColor`, `boxSize`, `cornerRadius`, `iconTint`.

## License & Attributions

Released under the [MIT License](LICENSE). See [NOTICE](NOTICE) for upstream open-source icon attributions (`@lobehub/icons-static-svg` MIT and `simple-icons` CC0-1.0).
