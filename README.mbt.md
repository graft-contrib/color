# color

English | [简体中文](README.zh-CN.md)

Color spaces (`sRGB`, linear RGB, `OKLab`, `OKLCH`, `HSL`, `HSV`, `HWB`, `CIE XYZ`, `CIE Lab/LCH`, `Display P3`, `Rec. 2020`), premultiplied blending, WCAG 2.1 and APCA contrast, ANSI quantization, and CSS Color 4 / X11 parsing across `native`, `wasm-gc`, and `js`. Core APIs work with pure MoonBit; optional Graft subpackages add typed color-space pipelines, ambient viewing contexts, and compile-time validated color/palette macros.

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
| `graft-contrib/color` | Core `Color` conversions, premultiplied blending, WCAG/APCA contrast, ANSI quantization, and CSS/X11 parsing (`mbt_compat = "strict"`). |
| `graft-contrib/color/plugin` | Compile-time `@color.hex$|`, `@color.css$|`, `@color.rgb!`, `@color.srgb!`, and `#@color.palette` macros. |
| `graft-contrib/color/space` | Typed `convert`, `blend_over`, `blend_checked`, `mix_oklch`, channel rows, and ambient `ViewingContext`. |
| `graft-contrib/color/space/model` | Space tags, `Straight`/`Premul` alpha markers, `ColorSpace` / `Gamut` traits, and `TypedColor[Space, Alpha]`. |

## Usage

### Palette & Literal Macros

Importing `graft-contrib/color` in `moon.pkg` automatically exports the plugin macros (`export_macros = "./plugin"`).

Validate literals and enforce WCAG contrast constraints at compile time:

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

`color/space` tracks color space and alpha premultiplication in the type system, restricting `blend_over` to `LinearRgb` + `Premul` and rejecting mismatched-space blends at compile time:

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

Thread tone mapping, exposure, whitepoint, and contrast targets through `using`/`given`:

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

The root `graft-contrib/color` package enforces `mbt_compat = "strict"` and works directly in standard `.mbt` with zero Graft dependency:

```mbt nocheck
///|
fn ensure_readable() -> (@color.Color, String) {
  let bg = @color.Color::parse_x11("rgb:1a/1b/26").unwrap()
  let fg = @color.Color::parse_css("#565f89").unwrap()
  let lifted = fg.ensure_contrast(bg, 4.5) // satisfies lifted.wcag_aa(bg)

  let accent = @color.Color::parse_css("oklch(0.62 0.21 259)").unwrap()
  (lifted, accent.to_css_rgb())
}
```
