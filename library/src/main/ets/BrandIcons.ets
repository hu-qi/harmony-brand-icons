export type BrandGroup = 'ai' | 'brand';

export interface BrandIconEntry {
  id: string;
  label: string;
  group: BrandGroup;
  brandColor: string;
  res: Resource;
  keywords: Array<string>;
}

/**
 * Curated open-source AI/LLM & popular brand vector icons for HarmonyOS ArkUI.
 * All SVGs are normalized to monochrome filled <path fill="#000000"> (no stroke)
 * so Image().fillColor(...) tints cleanly across light/dark HarmonyOS devices.
 */
export const BRAND_ICONS: Array<BrandIconEntry> = [
  // ===== 12 Popular AI & LLM Models / Tools =====
  { id: 'openai',     label: 'OpenAI',     group: 'ai', brandColor: '#10A37F', res: $r('app.media.brand_openai'),     keywords: ['openai', 'chatgpt', 'gpt'] },
  { id: 'claude',     label: 'Claude',     group: 'ai', brandColor: '#D97757', res: $r('app.media.brand_claude'),     keywords: ['claude', 'anthropic'] },
  { id: 'gemini',     label: 'Gemini',     group: 'ai', brandColor: '#1A73E8', res: $r('app.media.brand_gemini'),     keywords: ['gemini', 'google ai', 'bard'] },
  { id: 'deepseek',   label: 'DeepSeek',   group: 'ai', brandColor: '#4D6BFE', res: $r('app.media.brand_deepseek'),   keywords: ['deepseek', '深度求索'] },
  { id: 'cursor',     label: 'Cursor',     group: 'ai', brandColor: '#1C1917', res: $r('app.media.brand_cursor'),     keywords: ['cursor'] },
  { id: 'copilot',    label: 'Copilot',    group: 'ai', brandColor: '#6E40C9', res: $r('app.media.brand_copilot'),    keywords: ['copilot', 'github copilot'] },
  { id: 'perplexity', label: 'Perplexity', group: 'ai', brandColor: '#20808D', res: $r('app.media.brand_perplexity'), keywords: ['perplexity', 'pplx'] },
  { id: 'midjourney', label: 'Midjourney', group: 'ai', brandColor: '#3B3B98', res: $r('app.media.brand_midjourney'), keywords: ['midjourney', 'mj'] },
  { id: 'kimi',       label: 'Kimi',       group: 'ai', brandColor: '#2B303A', res: $r('app.media.brand_kimi'),       keywords: ['kimi', 'moonshot'] },
  { id: 'qwen',       label: 'Qwen',       group: 'ai', brandColor: '#615CED', res: $r('app.media.brand_qwen'),       keywords: ['qwen', '通义', '千问'] },
  { id: 'doubao',     label: 'Doubao',     group: 'ai', brandColor: '#1D5FD6', res: $r('app.media.brand_doubao'),     keywords: ['doubao', '豆包'] },
  { id: 'grok',       label: 'Grok',       group: 'ai', brandColor: '#1C1917', res: $r('app.media.brand_grok'),       keywords: ['grok', 'xai'] },

  // ===== 22 Global Media, Dev, Cloud & Ecosystem Brands =====
  { id: 'huawei',      label: 'Huawei',      group: 'brand', brandColor: '#C83E2B', res: $r('app.media.brand_huawei'),      keywords: ['huawei', '华为', 'cloud drive'] },
  { id: 'wechat',      label: 'WeChat',      group: 'brand', brandColor: '#197A4E', res: $r('app.media.brand_wechat'),      keywords: ['wechat', '微信'] },
  { id: 'alipay',      label: 'Alipay',      group: 'brand', brandColor: '#1D5FD6', res: $r('app.media.brand_alipay'),      keywords: ['alipay', '支付宝'] },
  { id: 'apple',       label: 'Apple',       group: 'brand', brandColor: '#1C1917', res: $r('app.media.brand_apple'),       keywords: ['apple', 'app store'] },
  { id: 'icloud',      label: 'iCloud+',     group: 'brand', brandColor: '#3B7DD8', res: $r('app.media.brand_icloud'),      keywords: ['icloud'] },
  { id: 'google',      label: 'Google',      group: 'brand', brandColor: '#4285F4', res: $r('app.media.brand_google'),      keywords: ['google', 'google one'] },
  { id: 'netflix',     label: 'Netflix',     group: 'brand', brandColor: '#C41E22', res: $r('app.media.brand_netflix'),     keywords: ['netflix', 'streammax'] },
  { id: 'spotify',     label: 'Spotify',     group: 'brand', brandColor: '#1DB954', res: $r('app.media.brand_spotify'),     keywords: ['spotify', 'hifi', 'music'] },
  { id: 'youtube',     label: 'YouTube',     group: 'brand', brandColor: '#E62117', res: $r('app.media.brand_youtube'),     keywords: ['youtube', 'ytb'] },
  { id: 'bilibili',    label: 'Bilibili',    group: 'brand', brandColor: '#FB7299', res: $r('app.media.brand_bilibili'),    keywords: ['bilibili', 'b站'] },
  { id: 'notion',      label: 'Notion',      group: 'brand', brandColor: '#1C1917', res: $r('app.media.brand_notion'),      keywords: ['notion', 'flownotes'] },
  { id: 'figma',       label: 'Figma',       group: 'brand', brandColor: '#A259FF', res: $r('app.media.brand_figma'),       keywords: ['figma'] },
  { id: 'github',      label: 'GitHub',      group: 'brand', brandColor: '#24292F', res: $r('app.media.brand_github'),      keywords: ['github'] },
  { id: 'vercel',      label: 'Vercel',      group: 'brand', brandColor: '#1C1917', res: $r('app.media.brand_vercel'),      keywords: ['vercel'] },
  { id: 'linear',      label: 'Linear',      group: 'brand', brandColor: '#5E6AD2', res: $r('app.media.brand_linear'),      keywords: ['linear'] },
  { id: 'raycast',     label: 'Raycast',     group: 'brand', brandColor: '#FF6363', res: $r('app.media.brand_raycast'),     keywords: ['raycast'] },
  { id: 'discord',     label: 'Discord',     group: 'brand', brandColor: '#5865F2', res: $r('app.media.brand_discord'),     keywords: ['discord', 'nitro'] },
  { id: '1password',   label: '1Password',   group: 'brand', brandColor: '#0064D2', res: $r('app.media.brand_1password'),   keywords: ['1password', 'password'] },
  { id: 'dropbox',     label: 'Dropbox',     group: 'brand', brandColor: '#0061FF', res: $r('app.media.brand_dropbox'),     keywords: ['dropbox'] },
  { id: 'playstation', label: 'PlayStation', group: 'brand', brandColor: '#003791', res: $r('app.media.brand_playstation'), keywords: ['playstation', 'psn', 'ps+'] },
  { id: 'steam',       label: 'Steam',       group: 'brand', brandColor: '#1B2838', res: $r('app.media.brand_steam'),       keywords: ['steam'] },
  { id: 'duolingo',    label: 'Duolingo',    group: 'brand', brandColor: '#58CC02', res: $r('app.media.brand_duolingo'),    keywords: ['duolingo', '多邻国'] }
];

export function findBrandIcon(iconId: string): BrandIconEntry | null {
  if (!iconId || iconId.trim().length === 0) {
    return null;
  }
  const key: string = iconId.trim().toLowerCase();
  for (let i = 0; i < BRAND_ICONS.length; i++) {
    if (BRAND_ICONS[i].id === key) {
      return BRAND_ICONS[i];
    }
  }
  return null;
}

export function matchBrandIconByName(name: string): BrandIconEntry | null {
  if (!name || name.trim().length === 0) {
    return null;
  }
  const lower: string = name.trim().toLowerCase();
  for (let i = 0; i < BRAND_ICONS.length; i++) {
    const entry: BrandIconEntry = BRAND_ICONS[i];
    for (let j = 0; j < entry.keywords.length; j++) {
      if (lower.includes(entry.keywords[j])) {
        return entry;
      }
    }
  }
  return null;
}

export function getBrandIconsByGroup(group: BrandGroup): Array<BrandIconEntry> {
  return BRAND_ICONS.filter((item: BrandIconEntry) => item.group === group);
}
