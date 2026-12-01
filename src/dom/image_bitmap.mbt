///|
#external
type ImageBitmap

///|
pub impl @js.Cast for ImageBitmap with fn into(value) {
  (value |> ffi_to_image_bitmap).to_option()
}

///|
pub impl @js.Cast for ImageBitmap with fn from(value) {
  value |> js_identity
}

///|
extern "js" fn ffi_to_image_bitmap(
  value : @js.Value,
) -> @js.Nullable[ImageBitmap] = "(value) => value instanceof ImageBitmap ? value : null"
