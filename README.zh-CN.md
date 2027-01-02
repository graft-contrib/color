# color

[English](README.md) | 简体中文

面向 MoonBit 的色彩空间与色彩运算库，支持 `sRGB`、线性 RGB、`OKLab`、`OKLCH`、`HSL`、`HSV`、`HWB`、`CIE XYZ`、`CIE Lab/LCH`、`Display P3`、`Rec. 2020` 转换，以及 premultiplied 混合、WCAG 2.1 / APCA 对比度、ANSI 量化与 CSS Color 4 / X11 解析，兼容 `native`、`wasm-gc` 和 `js`。核心包可直接用于纯 MoonBit；可选 Graft 子包提供类型化色彩空间管线、隐式 `ViewingContext` 以及编译期校验的色彩与调色板宏。

## Contents

- [Install](#install)
- [Packages](#packages)
- [Usage](#usage)
  - [Palette & Literal Macros](#palette--literal-macros)
  - [Typed Color Spaces](#typed-color-spaces)
  - [Viewing Context](#viewing-context)
- [Pure MoonBit](#pure-moonbit)

## Install

```bash
moon add graft-contrib/color
```

## Packages

| Package | Role |
|---|---|
| `graft-contrib/color` | 核心 `Color` 转换、premultiplied 混合、WCAG/APCA 对比度、ANSI 量化与 CSS/X11 解析（`mbt_compat = "strict"`）。 |
| `graft-contrib/color/plugin` | 编译期 `@color.hex$|`、`@color.css$|`、`@color.rgb!`、`@color.srgb!` 与 `#@color.palette` 宏。 |
| `graft-contrib/color/space` | 类型化 `convert`、`blend_over`、`blend_checked`、`mix_oklch`、通道 row 与隐式 `ViewingContext`。 |
| `graft-contrib/color/space/model` | 色彩空间标记、`Straight`/`Premul` alpha 标记、`ColorSpace` / `Gamut` trait 与 `TypedColor[Space, Alpha]`。 |

## Usage

### Palette & Literal Macros

在 `moon.pkg` 中导入 `graft-contrib/color` 后会自动导出插件宏（`export_macros = "./plugin"`）。

在编译期校验颜色字面量与 WCAG 对比度约束：

```gmbt
#@color.palette(bg="#1a1b26", fg="#c0caf5", check="fg:bg>=7.0")
#derive(Eq, Debug)
pub(all) struct NightPalette {
  bg : @color.Color
  fg : @color.Color
}

fn palette_demo() -> (NightPalette, @color.Color, @color.Color) {
  let theme = NightPalette::palette()
  let brand : @color.Color = @color.hex$|#ff8800
  let accent : @color.Color = @color.css$|oklch(0.7 0.15 180)
  (theme, brand, accent)
}
```

### Typed Color Spaces

`color/space` 在类型系统中追踪色彩空间与 alpha premultiplication 状态，限定 `blend_over` 仅接受 `LinearRgb` + `Premul`，并在编译期拒绝跨空间直接混合：

```gmbt
fn composite_linear() -> @color.Color {
  let fg = @space.linear_rgb(1.0, 0.0, 0.0, a=0.5) |> @space.to_premul
  let bg = @space.linear_rgb(0.0, 0.0, 1.0, a=1.0) |> @space.to_premul
  let blended = @space.blend_over(fg, bg) |> @space.to_straight
  @space.to_srgb8(blended)
}

fn mix_perceptual() -> @space.TypedColor[@space.Oklch, @space.Straight] {
  let warm = @space.oklch(0.65, 0.16, 20.0)
  let cool = @space.oklch(0.65, 0.16, 340.0)
  @space.mix_oklch(warm, cool, 0.5, hue=@color.HueInterpolation::Shorter)
}
```

### Viewing Context

通过 `using`/`given` 隐式传递 tone mapping、曝光、白点与对比度阈值：

```gmbt
fn tone_map_and_adapt() -> (@color.Color, Bool) {
  let rendered = {
    given _ctx : @space.ViewingContext = @space.ViewingContext::hdr_filmic(
      exposure=1.5,
    )
    @space.render_display(@space.linear_rgb(4.0, 2.0, 0.5))
  }

  let passes_aa = {
    given _ctx : @space.ViewingContext = @space.ViewingContext::srgb_aa()
    let bg = @space.oklch(0.2, 0.02, 260.0)
    let fg = @space.oklch(0.45, 0.06, 260.0)
    let adapted = @space.adapt_contrast(fg, bg)
    @space.meets_contrast(adapted, bg) // true
  }

  (rendered, passes_aa)
}
```

## Pure MoonBit

根包 `graft-contrib/color` 启用了 `mbt_compat = "strict"`，可直接在标准 `.mbt` 中使用，零 Graft 依赖：

```mbt
fn ensure_readable() -> (@color.Color, String) {
  let bg = @color.Color::parse_x11("rgb:1a/1b/26").unwrap()
  let fg = @color.Color::parse_css("#565f89").unwrap()
  let lifted = fg.ensure_contrast(bg, 4.5) // 满足 lifted.wcag_aa(bg)

  let accent = @color.Color::parse_css("oklch(0.62 0.21 259)").unwrap()
  (lifted, accent.to_css_rgb())
}
```
