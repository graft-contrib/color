# color/space

Typed color-space conversion, premultiplied blending, channel-row helpers, and ambient `ViewingContext` support for `graft-contrib/color`.

- Rejects mismatched color-space blends at compile time (`blend_checked`) and restricts `blend_over` to `LinearRgb` with `Premul`.
- Provides `convert`, `to_premul`, `to_straight`, `lerp`, `mix_oklch`, `to_row`, `from_row`, and `contrast_ratio`.
- Maps color spaces to named channel records and generates theme contrast reports (`theme_contrast_report`).
- Threads exposure, whitepoint, tone mapping, and contrast targets through `using`/`given` `ViewingContext`.

## Usage

```gmbt
fn blend_and_render() -> (@color.Color, @color.Color) {
  let fg = @space.linear_rgb(1.0, 0.0, 0.0, a=0.5) |> @space.to_premul
  let bg = @space.linear_rgb(0.0, 0.0, 1.0, a=1.0) |> @space.to_premul
  let blended = @space.blend_over(fg, bg) |> @space.to_straight

  given _ctx : @space.ViewingContext = @space.ViewingContext::hdr_filmic(
    exposure=1.5,
  )
  let hdr = @space.render_display(@space.linear_rgb(4.0, 2.0, 0.5))
  (@space.to_srgb8(blended), hdr)
}

fn adapt_theme() -> @space.TypedColor[@space.Oklch, @space.Straight] {
  given _ctx : @space.ViewingContext = @space.ViewingContext::srgb_aa()
  let bg = @space.oklch(0.2, 0.02, 260.0)
  let fg = @space.oklch(0.45, 0.06, 260.0)
  @space.adapt_contrast(fg, bg) // meets WCAG AA against bg
}
```
