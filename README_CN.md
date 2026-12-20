# brand-icons

[![ohpm](https://img.shields.io/badge/ohpm-brand--icons-orange?logo=openharmony&logoColor=white)](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
[![version](https://img.shields.io/badge/version-1.0.0-blue)](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
[![license](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![HarmonyOS](https://img.shields.io/badge/HarmonyOS-26.0.0-red?logo=huawei&logoColor=white)](https://developer.harmonyos.com)
[![AtomGit](https://img.shields.io/badge/AtomGit-huqi%2Fharmony--brand--icons-blue?logo=git&logoColor=white)](https://atomgit.com/huqi/harmony-brand-icons)

精选开源 **AI/LLM 及知名品牌 SVG 矢量图标库**，面向 HarmonyOS / OpenHarmony ArkUI（`.har`），图标取自 `@lobehub/icons-static-svg`（MIT）与 `simple-icons`（CC0-1.0），并已归一化为可被 `Image().fillColor(...)` 干净着色的形态。

> 为什么要做这个包？在 HarmonyOS ArkUI 中，`Image().fillColor(...)` 只对 SVG 的 `fill` 属性生效——图标如果写成 `stroke="currentColor"`，在真机上会渲染成一整块黑色。`brand-icons` 里的每个 SVG 都已归一化为纯填充 `<path fill="#000000">`（零 `stroke`），因此在亮色/暗色设备上都能干净着色。

## 效果预览

![Brand Icons 效果总览](docs/images/preview-gallery.png)

> 上图为按 `BrandBadge` 组件参数（圆角方块 + 品牌色底 + 52% 白色图标）渲染的 34 个图标效果总览。

## 特性

- **34 个精选单色矢量图标**：
  - **12 个 AI / LLM**：OpenAI、Claude、Gemini、DeepSeek、Cursor、GitHub Copilot、Perplexity、Midjourney、Kimi、Qwen、Doubao、Grok
  - **22 个全球及生态品牌**：Huawei、WeChat、Alipay、Apple、iCloud+、Google、Netflix、Spotify、YouTube、Bilibili、Notion、Figma、GitHub、Vercel、Linear、Raycast、Discord、1Password、Dropbox、PlayStation、Steam、Duolingo
- **关键词自动匹配**：`matchBrandIconByName("Claude Pro")` 自动解析到 Claude 图标和官方品牌色 `#D97757`。
- **开箱即用的 `BrandBadge` 组件**：圆角方形徽章，支持品牌图标 + 自动品牌色或首字母降级。
- **零依赖、体积极小**：纯 ArkTS + 紧凑的 SVG 矢量资源。

## 安装

```bash
ohpm install brand-icons
# 或简写
ohpm i brand-icons
```

> **当前状态**：`1.0.0` 已提交 OHPM，正在审核中，尚未能从仓库解析安装（`ohpm install brand-icons` 仍返回 404）。

审核通过前可改为引用本地 HAR：

```json5
{
  "dependencies": {
    "brand-icons": "file:../harmony-brand-icons/library/build/default/outputs/default/library.har"
  }
}
```

## 快速开始

### 1. 开箱即用的 `BrandBadge` 组件

```ets
import { BrandBadge } from 'brand-icons';

@Entry
@Component
struct DemoPage {
  build() {
    Row({ space: 12 }) {
      BrandBadge({ iconId: 'claude', fallbackName: 'Claude Pro' })
      BrandBadge({ fallbackName: 'ChatGPT Plus' }) // 自动匹配 OpenAI + #10A37F
      BrandBadge({ fallbackName: 'Local Gym', badgeColor: '#1C1917' }) // 降级为首字母 "L"
    }
  }
}
```

### 2. 注册表 API 与直接 SVG 着色

```ets
import {
  BRAND_ICONS,
  BrandIconEntry,
  findBrandIcon,
  getBrandIconsByGroup,
  matchBrandIconByName
} from 'brand-icons';

const aiIcons: Array<BrandIconEntry> = getBrandIconsByGroup('ai');
const matched: BrandIconEntry | null = matchBrandIconByName('DeepSeek API');

if (matched !== null) {
  Image(matched.res)
    .width(24)
    .height(24)
    .fillColor(matched.brandColor)
}
```

## API 参考

| 名称 | 类型 | 说明 |
|---|---|---|
| `BRAND_ICONS` | `Array<BrandIconEntry>` | 全量 34 个图标列表 |
| `findBrandIcon(iconId)` | `BrandIconEntry \| null` | 按 ID 精确查找（如 `"openai"`、`"claude"`） |
| `matchBrandIconByName(name)` | `BrandIconEntry \| null` | 关键词模糊匹配（如 `"ChatGPT"`、`"微信"`），支持中英文 |
| `getBrandIconsByGroup(group)` | `Array<BrandIconEntry>` | 按分组筛选：`'ai'` 或 `'brand'` |
| `BrandBadge` | `@Component` | 方形徽章组件，支持 `iconId`、`fallbackName`、`badgeColor`、`boxSize`、`cornerRadius`、`iconTint` |

### `BrandBadge` 参数

| 参数 | 类型 | 默认值 | 说明 |
|---|---|---|---|
| `iconId` | `string` | `''` | 图标 ID，也支持 `brand:` 前缀（如 `brand:openai`） |
| `fallbackName` | `string` | `''` | 未指定图标时用于关键词匹配；仍无结果则取首字母作为 Monogram |
| `badgeColor` | `string` | `''` | 自定义徽章底色，默认取图标品牌色 |
| `boxSize` | `number` | `42` | 徽章边长 |
| `cornerRadius` | `number` | `13` | 圆角半径 |
| `iconTint` | `string` | `'#FFFFFF'` | 图标/文字颜色 |

### `BrandIconEntry` 字段

```ts
interface BrandIconEntry {
  id: string;            // 图标 ID，如 'openai'
  label: string;         // 显示名，如 'OpenAI'
  group: 'ai' | 'brand'; // 分组
  brandColor: string;    // 品牌色，如 '#10A37F'
  res: Resource;         // 资源引用，直接传给 Image()
  keywords: Array<string>; // 关键词列表，用于模糊匹配
}
```

## 图标清单

### AI / LLM（12）

| ID | 名称 | 品牌色 |
|---|---|---|
| `openai` | OpenAI | `#10A37F` |
| `claude` | Claude | `#D97757` |
| `gemini` | Gemini | `#1A73E8` |
| `deepseek` | DeepSeek | `#4D6BFE` |
| `cursor` | Cursor | `#1C1917` |
| `copilot` | Copilot | `#6E40C9` |
| `perplexity` | Perplexity | `#20808D` |
| `midjourney` | Midjourney | `#3B3B98` |
| `kimi` | Kimi | `#2B303A` |
| `qwen` | Qwen（通义千问） | `#615CED` |
| `doubao` | Doubao（豆包） | `#1D5FD6` |
| `grok` | Grok | `#1C1917` |

### 品牌（22）

| ID | 名称 | 品牌色 | ID | 名称 | 品牌色 |
|---|---|---|---|---|---|
| `huawei` | Huawei | `#C83E2B` | `notion` | Notion | `#1C1917` |
| `wechat` | WeChat | `#197A4E` | `figma` | Figma | `#A259FF` |
| `alipay` | Alipay | `#1D5FD6` | `github` | GitHub | `#24292F` |
| `apple` | Apple | `#1C1917` | `vercel` | Vercel | `#1C1917` |
| `icloud` | iCloud+ | `#3B7DD8` | `linear` | Linear | `#5E6AD2` |
| `google` | Google | `#4285F4` | `raycast` | Raycast | `#FF6363` |
| `netflix` | Netflix | `#C41E22` | `discord` | Discord | `#5865F2` |
| `spotify` | Spotify | `#1DB954` | `1password` | 1Password | `#0064D2` |
| `youtube` | YouTube | `#E62117` | `dropbox` | Dropbox | `#0061FF` |
| `bilibili` | Bilibili | `#FB7299` | `playstation` | PlayStation | `#003791` |
| `duolingo` | Duolingo | `#58CC02` | `steam` | Steam | `#1B2838` |

## 真机 Demo

仓库内的 `entry/` 模块是完整的演示 Demo，包含三个页面：

- **图标总览**：34 个图标网格，支持全部 / AI / 品牌筛选
- **API 演示**：`matchBrandIconByName`、`findBrandIcon`、`getBrandIconsByGroup` 交互演示
- **SVG 着色**：深色底白色图标、浅色底品牌色图标、自定义尺寸、Monogram 降级

在 DevEco Studio 中打开项目，为 `entry` 模块配置自动签名后运行到真机即可查看。

## 相关链接

- 📦 ohpm 包：[ohpm.openharmony.cn](https://ohpm.openharmony.cn/ohpm/#/pkg/detail?pkgName=brand-icons)
- 🏠 源码仓库：[atomgit.com/huqi/harmony-brand-icons](https://atomgit.com/huqi/harmony-brand-icons)
- 📝 更新日志：[CHANGELOG.md](CHANGELOG.md)
- 🇬🇧 English README：[README.md](README.md)

## 许可证与署名

以 [MIT License](LICENSE) 发布。上游开源图标署名见 [NOTICE](NOTICE)（`@lobehub/icons-static-svg` MIT 与 `simple-icons` CC0-1.0）。
