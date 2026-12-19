import { BrandIconEntry, findBrandIcon, matchBrandIconByName } from '../BrandIcons';

/**
 * Ready-to-use HarmonyOS ArkUI squircle badge component that renders a curated
 * brand/AI vector SVG with automatic brand color fallback or monogram text.
 */
@Component
export struct BrandBadge {
  @Prop iconId: string = '';
  @Prop fallbackName: string = '';
  @Prop badgeColor: string = '';
  @Prop boxSize: number = 42;
  @Prop cornerRadius: number = 13;
  @Prop iconTint: string = '#FFFFFF';

  private resolveEntry(): BrandIconEntry | null {
    const cleanId: string = this.iconId.startsWith('brand:') ? this.iconId.slice(6) : this.iconId;
    return findBrandIcon(cleanId) ?? matchBrandIconByName(this.fallbackName);
  }

  private resolveBg(entry: BrandIconEntry | null): string {
    if (this.badgeColor.trim().length > 0) {
      return this.badgeColor;
    }
    return entry !== null ? entry.brandColor : '#1C1917';
  }

  private resolveMonogram(): string {
    const clean: string = this.fallbackName.trim();
    return clean.length > 0 ? clean.slice(0, 1).toUpperCase() : '?';
  }

  build() {
    Stack({ alignContent: Alignment.Center }) {
      if (this.resolveEntry() !== null) {
        Image(this.resolveEntry()!.res)
          .width(Math.round(this.boxSize * 0.52))
          .height(Math.round(this.boxSize * 0.52))
          .fillColor(this.iconTint)
      } else {
        Text(this.resolveMonogram())
          .fontSize(Math.round(this.boxSize * 0.42))
          .fontWeight(FontWeight.Bolder)
          .fontColor(this.iconTint)
      }
    }
    .width(this.boxSize)
    .height(this.boxSize)
    .borderRadius(this.cornerRadius)
    .backgroundColor(this.resolveBg(this.resolveEntry()))
  }
}
