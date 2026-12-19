import { LengthMetrics } from '@kit.ArkUI';
import {
  BRAND_ICONS,
  BrandIconEntry,
  BrandBadge,
  findBrandIcon,
  matchBrandIconByName,
  getBrandIconsByGroup
} from 'brand-icons';

// 当前激活的 Tab
type TabId = 'gallery' | 'api' | 'tint';

interface TabItem {
  id: TabId;
  label: string;
}

interface ChipItem {
  key: string;
  label: string;
}

interface SizeDemo {
  id: string;
  size: number;
  radius: number;
}

interface MonogramDemo {
  name: string;
  color: string;
}

const TABS: Array<TabItem> = [
  { id: 'gallery', label: '图标总览' },
  { id: 'api', label: 'API 演示' },
  { id: 'tint', label: 'SVG 着色' }
];

const SIZE_DEMOS: Array<SizeDemo> = [
  { id: 'openai', size: 32, radius: 8 },
  { id: 'openai', size: 44, radius: 12 },
  { id: 'openai', size: 56, radius: 16 },
  { id: 'openai', size: 72, radius: 20 },
  { id: 'openai', size: 88, radius: 26 }
];

const MONOGRAM_DEMOS: Array<MonogramDemo> = [
  { name: 'Kiro', color: '#4D6BFE' },
  { name: '飞书', color: '#3370FF' },
  { name: 'Slack', color: '#611F69' },
  { name: 'Zoom', color: '#2D8CFF' }
];

@Entry
@Component
struct Index {
  @State activeTab: TabId = 'gallery';
  @State filterGroup: string = 'all';
  @State matchInput: string = 'ChatGPT';
  @State matchResult: BrandIconEntry | null = matchBrandIconByName('ChatGPT');

  private aiIcons: Array<BrandIconEntry> = getBrandIconsByGroup('ai');
  private brandIcons: Array<BrandIconEntry> = getBrandIconsByGroup('brand');

  get displayIcons(): Array<BrandIconEntry> {
    if (this.filterGroup === 'ai') {
      return this.aiIcons;
    }
    if (this.filterGroup === 'brand') {
      return this.brandIcons;
    }
    return BRAND_ICONS;
  }

  get filterChips(): Array<ChipItem> {
    return [
      { key: 'all', label: `全部 (${BRAND_ICONS.length})` },
      { key: 'ai', label: `AI/LLM (${this.aiIcons.length})` },
      { key: 'brand', label: `品牌 (${this.brandIcons.length})` }
    ];
  }

  @Builder
  TabBar() {
    Row() {
      ForEach(TABS, (tab: TabItem) => {
        Column() {
          Text(tab.label)
            .fontSize(14)
            .fontWeight(this.activeTab === tab.id ? FontWeight.Bold : FontWeight.Normal)
            .fontColor(this.activeTab === tab.id ? '#4D6BFE' : '#888888')
          Divider()
            .strokeWidth(2)
            .color(this.activeTab === tab.id ? '#4D6BFE' : Color.Transparent)
            .margin({ top: 6 })
        }
        .layoutWeight(1)
        .padding({ top: 10, bottom: 4 })
        .onClick(() => {
          this.activeTab = tab.id;
        })
      })
    }
    .width('100%')
    .backgroundColor(Color.White)
    .shadow({ radius: 4, color: '#0F000000', offsetY: 2 })
  }

  @Builder
  FilterChips() {
    Row({ space: 8 }) {
      ForEach(this.filterChips, (chip: ChipItem) => {
        Text(chip.label)
          .fontSize(12)
          .fontColor(this.filterGroup === chip.key ? Color.White : '#4D6BFE')
          .backgroundColor(this.filterGroup === chip.key ? '#4D6BFE' : '#EEF0FF')
          .borderRadius(20)
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .onClick(() => {
            this.filterGroup = chip.key;
          })
      })
    }
    .padding({ left: 16, right: 16, top: 12, bottom: 4 })
  }

  @Builder
  IconCard(entry: BrandIconEntry) {
    Column({ space: 6 }) {
      BrandBadge({ iconId: entry.id, boxSize: 48, cornerRadius: 14 })
      Text(entry.label)
        .fontSize(11)
        .fontColor('#333333')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
      Text(entry.brandColor)
        .fontSize(9)
        .fontColor('#999999')
    }
    .width(80)
    .padding({ top: 10, bottom: 10 })
    .borderRadius(12)
    .backgroundColor(Color.White)
    .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
  }

  @Builder
  GalleryTab() {
    Column() {
      this.FilterChips()
      Grid() {
        ForEach(this.displayIcons, (entry: BrandIconEntry) => {
          GridItem() {
            this.IconCard(entry)
          }
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .columnsGap(12)
      .rowsGap(12)
      .padding({ left: 16, right: 16, top: 8, bottom: 24 })
      .layoutWeight(1)
    }
    .width('100%')
    .layoutWeight(1)
  }

  @Builder
  ApiTab() {
    Scroll() {
      Column({ space: 16 }) {
        // matchBrandIconByName
        Column({ space: 10 }) {
          Text('matchBrandIconByName()')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Text('输入任意关键词自动匹配图标，支持中英文')
            .fontSize(12)
            .fontColor('#888888')
          Row({ space: 10 }) {
            TextInput({ placeholder: '试试 "微信" "ChatGPT" "b站"', text: this.matchInput })
              .layoutWeight(1)
              .height(40)
              .fontSize(14)
              .onChange((v: string) => {
                this.matchInput = v;
                this.matchResult = matchBrandIconByName(v);
              })
          }
          if (this.matchResult !== null) {
            Row({ space: 12 }) {
              BrandBadge({ iconId: this.matchResult!.id, boxSize: 52, cornerRadius: 16 })
              Column({ space: 4 }) {
                Text(this.matchResult!.label)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                Text(`id: ${this.matchResult!.id}`)
                  .fontSize(12)
                  .fontColor('#888888')
                Text(`group: ${this.matchResult!.group}`)
                  .fontSize(12)
                  .fontColor('#888888')
                Row({ space: 6 }) {
                  Text('品牌色')
                    .fontSize(11)
                    .fontColor('#888888')
                  Text(this.matchResult!.brandColor)
                    .fontSize(11)
                    .fontColor(Color.White)
                    .backgroundColor(this.matchResult!.brandColor)
                    .padding({ left: 8, right: 8, top: 2, bottom: 2 })
                    .borderRadius(4)
                }
              }
              .alignItems(HorizontalAlign.Start)
            }
            .padding(12)
            .backgroundColor('#F8F9FF')
            .borderRadius(12)
            .width('100%')
          } else {
            Text('未找到匹配图标')
              .fontSize(13)
              .fontColor('#BBBBBB')
              .padding(12)
          }
        }
        .alignItems(HorizontalAlign.Start)
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')

        // findBrandIcon
        Column({ space: 10 }) {
          Text('findBrandIcon()')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Text('按精确 ID 查找')
            .fontSize(12)
            .fontColor('#888888')
          Row({ space: 10 }) {
            ForEach(['openai', 'claude', 'deepseek', 'wechat', 'bilibili'], (id: string) => {
              Column({ space: 4 }) {
                BrandBadge({ iconId: id, boxSize: 44, cornerRadius: 13 })
                Text(id)
                  .fontSize(10)
                  .fontColor('#666666')
              }
            })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
        }
        .alignItems(HorizontalAlign.Start)
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')

        // getBrandIconsByGroup
        Column({ space: 10 }) {
          Text('getBrandIconsByGroup()')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Text('按分组批量获取')
            .fontSize(12)
            .fontColor('#888888')
          Text('AI / LLM 分组')
            .fontSize(13)
            .fontColor('#4D6BFE')
            .fontWeight(FontWeight.Medium)
          Flex({ wrap: FlexWrap.Wrap, space: { main: LengthMetrics.vp(8), cross: LengthMetrics.vp(8) } }) {
            ForEach(this.aiIcons, (entry: BrandIconEntry) => {
              BrandBadge({ iconId: entry.id, boxSize: 40, cornerRadius: 12 })
            })
          }
          Text('品牌分组')
            .fontSize(13)
            .fontColor('#FF6363')
            .fontWeight(FontWeight.Medium)
          Flex({ wrap: FlexWrap.Wrap, space: { main: LengthMetrics.vp(8), cross: LengthMetrics.vp(8) } }) {
            ForEach(this.brandIcons, (entry: BrandIconEntry) => {
              BrandBadge({ iconId: entry.id, boxSize: 40, cornerRadius: 12 })
            })
          }
        }
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')
        .alignItems(HorizontalAlign.Start)
      }
      .padding({ left: 16, right: 16, top: 16, bottom: 32 })
      .width('100%')
    }
    .layoutWeight(1)
    .scrollBar(BarState.Off)
  }

  @Builder
  TintTab() {
    Scroll() {
      Column({ space: 16 }) {
        // 深色背景白色图标
        Column({ space: 12 }) {
          Text('深色背景 · 白色图标')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Flex({ wrap: FlexWrap.Wrap, space: { main: LengthMetrics.vp(10), cross: LengthMetrics.vp(10) } }) {
            ForEach(
              ['openai', 'claude', 'gemini', 'deepseek', 'cursor', 'copilot',
                'github', 'notion', 'figma', 'vercel', 'linear', 'discord'],
              (id: string) => {
                BrandBadge({ iconId: id, boxSize: 52, cornerRadius: 16, iconTint: '#FFFFFF' })
              }
            )
          }
        }
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')
        .alignItems(HorizontalAlign.Start)

        // 浅色背景品牌色图标
        Column({ space: 12 }) {
          Text('浅色背景 · 品牌色图标')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Flex({ wrap: FlexWrap.Wrap, space: { main: LengthMetrics.vp(10), cross: LengthMetrics.vp(10) } }) {
            ForEach(BRAND_ICONS.slice(0, 12), (entry: BrandIconEntry) => {
              Column({ space: 4 }) {
                Stack({ alignContent: Alignment.Center }) {
                  Image(entry.res)
                    .width(28)
                    .height(28)
                    .fillColor(entry.brandColor)
                }
                .width(52)
                .height(52)
                .borderRadius(16)
                .backgroundColor('#F4F5FF')
                Text(entry.label)
                  .fontSize(10)
                  .fontColor('#666666')
              }
            })
          }
        }
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')
        .alignItems(HorizontalAlign.Start)

        // 自定义尺寸演示
        Column({ space: 12 }) {
          Text('自定义尺寸')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Row({ space: 12 }) {
            ForEach(SIZE_DEMOS, (item: SizeDemo) => {
              BrandBadge({ iconId: item.id, boxSize: item.size, cornerRadius: item.radius })
            })
          }
          .alignItems(VerticalAlign.Bottom)
        }
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')
        .alignItems(HorizontalAlign.Start)

        // Monogram 降级
        Column({ space: 12 }) {
          Text('Monogram 降级')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Text('未命中图标时自动取首字母')
            .fontSize(12)
            .fontColor('#888888')
          Row({ space: 10 }) {
            ForEach(MONOGRAM_DEMOS, (item: MonogramDemo) => {
              Column({ space: 4 }) {
                BrandBadge({ fallbackName: item.name, badgeColor: item.color, boxSize: 52, cornerRadius: 16 })
                Text(item.name)
                  .fontSize(11)
                  .fontColor('#666666')
              }
            })
          }
        }
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(16)
        .shadow({ radius: 6, color: '#0A000000', offsetY: 2 })
        .width('100%')
        .alignItems(HorizontalAlign.Start)
      }
      .padding({ left: 16, right: 16, top: 16, bottom: 32 })
      .width('100%')
    }
    .layoutWeight(1)
    .scrollBar(BarState.Off)
  }

  build() {
    Column() {
      // 顶部标题
      Row() {
        Column({ space: 2 }) {
          Text('Brand Icons')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1C1917')
          Text(`HarmonyOS ArkUI · ${BRAND_ICONS.length} 个图标`)
            .fontSize(13)
            .fontColor('#888888')
        }
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 12 })
      .backgroundColor(Color.White)

      // Tab 栏
      this.TabBar()

      // 内容区
      if (this.activeTab === 'gallery') {
        this.GalleryTab()
      } else if (this.activeTab === 'api') {
        this.ApiTab()
      } else {
        this.TintTab()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6FA')
  }
}
