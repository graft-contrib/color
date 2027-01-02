# color/plugin

Compile-time color literal and palette macros for `graft-contrib/color` across `native`, `wasm-gc`, and `js`.

- `@color.hex!(...)` / `@color.hex$|...`: validated `#RGB`, `#RGBA`, `#RRGGBB`, and `#RRGGBBAA` literals lowered to `@color.Color` constants.
- `@color.rgb!(r, g, b[, a])`: range-checked (`0..=255`) RGB/RGBA literals lowered to `@color.Color` constants.
- `@color.srgb!(...)`: validated hex or CSS literals lowered to `@space.srgb(...)`.
- `@color.css!(...)` / `@color.css$|...`: validated CSS Color 4 literals including `display-p3` and `rec2020`.
- `#@color.palette(...)`: generates `palette()`, per-swatch accessors, `swatches()`, and `min_contrast()` with compile-time WCAG 2.1 contrast checks.

## Usage

Importing `graft-contrib/color` in `moon.pkg` automatically exports these macros via `export_macros = "./plugin"`. To bind them explicitly under a custom alias:

```
uses {
  "graft-contrib/color/plugin" @color,
}
```

```gmbt
#@color.palette(bg="#1a1b26", fg="#c0caf5", check="fg:bg>=7.0")
#derive(Eq, Debug)
pub(all) struct NightPalette {
  bg : @color.Color
  fg : @color.Color
}

fn literals() -> (@color.Color, @color.Color, NightPalette) {
  let brand : @color.Color = @color.hex$|#ff8800
  let accent : @color.Color = @color.css$|oklch(0.7 0.15 180)
  let theme = NightPalette::palette()
  (brand, accent, theme)
}
```
