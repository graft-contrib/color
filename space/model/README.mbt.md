# color/space/model

Color-space, gamut, and alpha-state traits, phantom space tags (`Srgb`, `LinearRgb`, `Oklab`, `Oklch`, `Hsl`, `Lab`, `DisplayP3`, `Xyz`), channel record types, and `TypedColor[Space, Alpha]` for `graft-contrib/color/space`.

## Usage

```gmbt
fn roundtrip_oklch(r : Double, g : Double, b : Double) -> @model.TypedColor[@model.Oklch, @model.Straight] {
  let (lr, lg, lb) = @model.srgb_to_linear_triple(r, g, b)
  let (l, c, h) = @model.linear_to_oklch_triple(lr, lg, lb)
  @model.TypedColor::from_channels(l, c, h, 1.0)
}

fn inspect_alpha() -> (Bool, String) {
  let premul = @model.Premul::{}
  // (true, "premul")
  (
    @model.AlphaState::is_premultiplied(premul),
    @model.AlphaState::alpha_state_name(premul),
  )
}
```
