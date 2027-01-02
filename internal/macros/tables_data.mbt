///|
/// Row-major 3x3 linear color-space transformation matrix shared with
/// `color/internal/macros` compile-time table codegen.
#doc(hidden)
#derive(Eq, Debug)
pub(all) struct Mat3 {
  m00 : Double
  m01 : Double
  m02 : Double
  m10 : Double
  m11 : Double
  m12 : Double
  m20 : Double
  m21 : Double
  m22 : Double
}

///|
#doc(hidden)
pub fn Mat3::mul(
  self : Mat3,
  x : Double,
  y : Double,
  z : Double,
) -> (Double, Double, Double) {
  (
    self.m00 * x + self.m01 * y + self.m02 * z,
    self.m10 * x + self.m11 * y + self.m12 * z,
    self.m20 * x + self.m21 * y + self.m22 * z,
  )
}

///|
#doc(hidden)
pub fn mat3_srgb_to_xyz() -> Mat3 {
  {
    m00: 0.4124564,
    m01: 0.3575761,
    m02: 0.1804375,
    m10: 0.2126729,
    m11: 0.7151522,
    m12: 0.0721750,
    m20: 0.0193339,
    m21: 0.1191920,
    m22: 0.9503041,
  }
}

///|
#doc(hidden)
pub fn mat3_xyz_to_srgb() -> Mat3 {
  {
    m00: 3.2404542,
    m01: -1.5371385,
    m02: -0.4985314,
    m10: -0.9692660,
    m11: 1.8760108,
    m12: 0.0415560,
    m20: 0.0556434,
    m21: -0.2040259,
    m22: 1.0572252,
  }
}

///|
#doc(hidden)
pub fn mat3_p3_to_xyz() -> Mat3 {
  {
    m00: 0.4865709486482162,
    m01: 0.26566769316909306,
    m02: 0.1982172852343625,
    m10: 0.2289745640697488,
    m11: 0.6917385218365064,
    m12: 0.079286914093745,
    m20: 0.0,
    m21: 0.04511338185890264,
    m22: 1.043944368900976,
  }
}

///|
#doc(hidden)
pub fn mat3_xyz_to_p3() -> Mat3 {
  {
    m00: 2.493496911941425,
    m01: -0.9313836179191239,
    m02: -0.40271078445071684,
    m10: -0.8294889695615747,
    m11: 1.7626640603183463,
    m12: 0.023624685841943577,
    m20: 0.03584583024378447,
    m21: -0.07617238926804182,
    m22: 0.9568845240076872,
  }
}

///|
#doc(hidden)
pub fn mat3_rec2020_to_xyz() -> Mat3 {
  {
    m00: 0.6369580483012914,
    m01: 0.14461690358620832,
    m02: 0.1688809751641721,
    m10: 0.2627002120112671,
    m11: 0.6779980715188708,
    m12: 0.05930171646986196,
    m20: 0.0,
    m21: 0.028072693049087428,
    m22: 1.060985057710791,
  }
}

///|
#doc(hidden)
pub fn mat3_xyz_to_rec2020() -> Mat3 {
  {
    m00: 1.716651187971268,
    m01: -0.355670783776392,
    m02: -0.253366281373660,
    m10: -0.666684351832489,
    m11: 1.616481236634939,
    m12: 0.015768545813911,
    m20: 0.017639857445311,
    m21: -0.042770613257809,
    m22: 0.942103121235474,
  }
}

///|
#doc(hidden)
pub fn mat3_linear_srgb_to_lms() -> Mat3 {
  {
    m00: 0.4122214708,
    m01: 0.5363325363,
    m02: 0.0514459929,
    m10: 0.2119034982,
    m11: 0.6806995451,
    m12: 0.1073969566,
    m20: 0.0883024619,
    m21: 0.2817188376,
    m22: 0.6299787005,
  }
}

///|
#doc(hidden)
pub fn mat3_lms_to_oklab() -> Mat3 {
  {
    m00: 0.2104542553,
    m01: 0.7936177850,
    m02: -0.0040720468,
    m10: 1.9779984951,
    m11: -2.4285922050,
    m12: 0.4505937099,
    m20: 0.0259040371,
    m21: 0.7827717662,
    m22: -0.8086757660,
  }
}

///|
#doc(hidden)
pub fn mat3_oklab_to_lms_cbrt() -> Mat3 {
  {
    m00: 1.0,
    m01: 0.3963377774,
    m02: 0.2158037573,
    m10: 1.0,
    m11: -0.1055613458,
    m12: -0.0638541728,
    m20: 1.0,
    m21: -0.0894841775,
    m22: -1.2914855480,
  }
}

///|
#doc(hidden)
pub fn mat3_lms_to_linear_srgb() -> Mat3 {
  {
    m00: 4.0767416621,
    m01: -3.3077115913,
    m02: 0.2309699292,
    m10: -1.2684380046,
    m11: 2.6097574011,
    m12: -0.3413193965,
    m20: -0.0041960863,
    m21: -0.7034186147,
    m22: 1.7076147010,
  }
}

///|
/// Canonical W3C CSS Color 4 148 named color pairs (single source of truth
/// shared with `color/internal/macros` compile-time table codegen).
#doc(hidden)
pub fn w3c_css_named_pairs() -> Array[(String, UInt32)] {
  [
    ("aliceblue", 0xF0F8FFU),
    ("antiquewhite", 0xFAEBD7U),
    ("aqua", 0x00FFFFU),
    ("aquamarine", 0x7FFFD4U),
    ("azure", 0xF0FFFFU),
    ("beige", 0xF5F5DCU),
    ("bisque", 0xFFE4C4U),
    ("black", 0x000000U),
    ("blanchedalmond", 0xFFEBCDU),
    ("blue", 0x0000FFU),
    ("blueviolet", 0x8A2BE2U),
    ("brown", 0xA52A2AU),
    ("burlywood", 0xDEB887U),
    ("cadetblue", 0x5F9EA0U),
    ("chartreuse", 0x7FFF00U),
    ("chocolate", 0xD2691EU),
    ("coral", 0xFF7F50U),
    ("cornflowerblue", 0x6495EDU),
    ("cornsilk", 0xFFF8DCU),
    ("crimson", 0xDC143CU),
    ("cyan", 0x00FFFFU),
    ("darkblue", 0x00008BU),
    ("darkcyan", 0x008B8BU),
    ("darkgoldenrod", 0xB8860BU),
    ("darkgray", 0xA9A9A9U),
    ("darkgrey", 0xA9A9A9U),
    ("darkgreen", 0x006400U),
    ("darkkhaki", 0xBDB76BU),
    ("darkmagenta", 0x8B008BU),
    ("darkolivegreen", 0x556B2FU),
    ("darkorange", 0xFF8C00U),
    ("darkorchid", 0x9932CCU),
    ("darkred", 0x8B0000U),
    ("darksalmon", 0xE9967AU),
    ("darkseagreen", 0x8FBC8FU),
    ("darkslateblue", 0x483D8BU),
    ("darkslategray", 0x2F4F4FU),
    ("darkslategrey", 0x2F4F4FU),
    ("darkturquoise", 0x00CED1U),
    ("darkviolet", 0x9400D3U),
    ("deeppink", 0xFF1493U),
    ("deepskyblue", 0x00BFFFU),
    ("dimgray", 0x696969U),
    ("dimgrey", 0x696969U),
    ("dodgerblue", 0x1E90FFU),
    ("firebrick", 0xB22222U),
    ("floralwhite", 0xFFFAF0U),
    ("forestgreen", 0x228B22U),
    ("fuchsia", 0xFF00FFU),
    ("gainsboro", 0xDCDCDCU),
    ("ghostwhite", 0xF8F8FFU),
    ("gold", 0xFFD700U),
    ("goldenrod", 0xDAA520U),
    ("gray", 0x808080U),
    ("grey", 0x808080U),
    ("green", 0x008000U),
    ("greenyellow", 0xADFF2FU),
    ("honeydew", 0xF0FFF0U),
    ("hotpink", 0xFF69B4U),
    ("indianred", 0xCD5C5CU),
    ("indigo", 0x4B0082U),
    ("ivory", 0xFFFFF0U),
    ("khaki", 0xF0E68CU),
    ("lavender", 0xE6E6FAU),
    ("lavenderblush", 0xFFF0F5U),
    ("lawngreen", 0x7CFC00U),
    ("lemonchiffon", 0xFFFACDU),
    ("lightblue", 0xADD8E6U),
    ("lightcoral", 0xF08080U),
    ("lightcyan", 0xE0FFFFU),
    ("lightgoldenrodyellow", 0xFAFAD2U),
    ("lightgray", 0xD3D3D3U),
    ("lightgrey", 0xD3D3D3U),
    ("lightgreen", 0x90EE90U),
    ("lightpink", 0xFFB6C1U),
    ("lightsalmon", 0xFFA07AU),
    ("lightseagreen", 0x20B2AAU),
    ("lightskyblue", 0x87CEFAU),
    ("lightslategray", 0x778899U),
    ("lightslategrey", 0x778899U),
    ("lightsteelblue", 0xB0C4DEU),
    ("lightyellow", 0xFFFFE0U),
    ("lime", 0x00FF00U),
    ("limegreen", 0x32CD32U),
    ("linen", 0xFAF0E6U),
    ("magenta", 0xFF00FFU),
    ("maroon", 0x800000U),
    ("mediumaquamarine", 0x66CDAAU),
    ("mediumblue", 0x0000CDU),
    ("mediumorchid", 0xBA55D3U),
    ("mediumpurple", 0x9370DBU),
    ("mediumseagreen", 0x3CB371U),
    ("mediumslateblue", 0x7B68EEU),
    ("mediumspringgreen", 0x00FA9AU),
    ("mediumturquoise", 0x48D1CCU),
    ("mediumvioletred", 0xC71585U),
    ("midnightblue", 0x191970U),
    ("mintcream", 0xF5FFFAU),
    ("mistyrose", 0xFFE4E1U),
    ("moccasin", 0xFFE4B5U),
    ("navajowhite", 0xFFDEADU),
    ("navy", 0x000080U),
    ("oldlace", 0xFDF5E6U),
    ("olive", 0x808000U),
    ("olivedrab", 0x6B8E23U),
    ("orange", 0xFFA500U),
    ("orangered", 0xFF4500U),
    ("orchid", 0xDA70D6U),
    ("palegoldenrod", 0xEEE8AAU),
    ("palegreen", 0x98FB98U),
    ("paleturquoise", 0xAFEEEEU),
    ("palevioletred", 0xDB7093U),
    ("papayawhip", 0xFFEFD5U),
    ("peachpuff", 0xFFDAB9U),
    ("peru", 0xCD853FU),
    ("pink", 0xFFC0CBU),
    ("plum", 0xDDA0DDU),
    ("powderblue", 0xB0E0E6U),
    ("purple", 0x800080U),
    ("rebeccapurple", 0x663399U),
    ("red", 0xFF0000U),
    ("rosybrown", 0xBC8F8FU),
    ("royalblue", 0x4169E1U),
    ("saddlebrown", 0x8B4513U),
    ("salmon", 0xFA8072U),
    ("sandybrown", 0xF4A460U),
    ("seagreen", 0x2E8B57U),
    ("seashell", 0xFFF5EEU),
    ("sienna", 0xA0522DU),
    ("silver", 0xC0C0C0U),
    ("skyblue", 0x87CEEBU),
    ("slateblue", 0x6A5ACDU),
    ("slategray", 0x708090U),
    ("slategrey", 0x708090U),
    ("snow", 0xFFFAFAU),
    ("springgreen", 0x00FF7FU),
    ("steelblue", 0x4682B4U),
    ("tan", 0xD2B48CU),
    ("teal", 0x008080U),
    ("thistle", 0xD8BFD8U),
    ("tomato", 0xFF6347U),
    ("turquoise", 0x40E0D0U),
    ("violet", 0xEE82EEU),
    ("wheat", 0xF5DEB3U),
    ("white", 0xFFFFFFU),
    ("whitesmoke", 0xF5F5F5U),
    ("yellow", 0xFFFF00U),
    ("yellowgreen", 0x9ACD32U),
  ]
}
