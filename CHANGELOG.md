# Changelog

## Unreleased

- 修正 `library/README.md` 中残留的旧 scope 包名（`@huqi/brand-icons` → `brand-icons`）。`1.0.0` 的 HAR 已包含旧文案，需在下一版本重新打包发布。

## 1.0.0 (2026-12-19)

- Initial release of `brand-icons` for HarmonyOS / OpenHarmony ArkUI Stage mode. Submitted to OHPM on 2026-12-20 and pending review; not yet installable from the registry.
- Added 34 monochrome `<path fill="#000000">` SVGs normalized for ArkUI `Image().fillColor(...)`:
  - **12 AI & LLM icons**: OpenAI, Claude, Gemini, DeepSeek, Cursor, GitHub Copilot, Perplexity, Midjourney, Kimi, Qwen, Doubao, Grok.
  - **22 Brand / Ecosystem icons**: Huawei, WeChat, Alipay, Apple, iCloud+, Google, Netflix, Spotify, YouTube, Bilibili, Notion, Figma, GitHub, Vercel, Linear, Raycast, Discord, 1Password, Dropbox, PlayStation, Steam, Duolingo.
- Added `findBrandIcon`, `matchBrandIconByName`, `getBrandIconsByGroup`, and ready-to-use `BrandBadge` ArkUI component.
