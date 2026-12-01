///|
#external
type HTMLVideoElement

///|
pub impl IsEventTarget for HTMLVideoElement

///|
pub impl IsNode for HTMLVideoElement

///|
pub impl IsElement for HTMLVideoElement

///|
pub impl IsHtmlElement for HTMLVideoElement

///|
pub impl IsHTMLMediaElement for HTMLVideoElement

///|
pub impl @js.Cast for HTMLVideoElement with fn into(value) {
  (value |> ffi_to_html_video_element).to_option()
}

///|
pub impl @js.Cast for HTMLVideoElement with fn from(value) {
  value |> js_identity
}
