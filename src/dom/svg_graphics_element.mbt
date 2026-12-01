///|
/// https://developer.mozilla.org/en-US/docs/Web/API/SVGGraphicsElement
type SVGGraphicsElement

///|
pub impl IsEventTarget for SVGGraphicsElement

///|
pub impl IsNode for SVGGraphicsElement

///|
pub impl IsElement for SVGGraphicsElement

///|
pub impl IsSVGElement for SVGGraphicsElement

///|
pub impl IsSVGGraphicsElement for SVGGraphicsElement

///|
pub trait IsSVGGraphicsElement: IsSVGElement {
  fn as_svg_graphics_element(Self) -> SVGGraphicsElement = _
  fn get_required_extensions(Self) -> String = _
  fn get_system_language(Self) -> SVGStringList = _
  fn get_transform(Self) -> SVGAnimatedTransformList = _
  fn get_bbox(Self) -> DOMRect = _
  fn get_ctm(Self) -> DOMMatrix = _
  fn get_screen_ctm(Self) -> DOMMatrix = _
}

///|
pub impl @js.Cast for SVGGraphicsElement with fn into(value) {
  (value |> ffi_to_svg_graphics_element).to_option()
}

///|
pub impl @js.Cast for SVGGraphicsElement with fn from(value) {
  value |> js_identity
}

///|
type SVGStringList

///|
type SVGAnimatedTransformList

///|
type DOMMatrix

///|
impl IsSVGGraphicsElement with fn as_svg_graphics_element(s) {
  s |> js_identity
}

///|
impl IsSVGGraphicsElement with fn get_required_extensions(s) {
  s |> js_identity |> ffi_get_required_extensions
}

///|
impl IsSVGGraphicsElement with fn get_system_language(s) {
  s |> js_identity |> ffi_get_system_language
}

///|
impl IsSVGGraphicsElement with fn get_transform(s) {
  s |> js_identity |> ffi_get_transform
}

///|
impl IsSVGGraphicsElement with fn get_bbox(s) {
  s |> js_identity |> ffi_get_bbox
}

///|
impl IsSVGGraphicsElement with fn get_ctm(s) {
  s |> js_identity |> ffi_get_ctm
}

///|
impl IsSVGGraphicsElement with fn get_screen_ctm(s) {
  s |> js_identity |> ffi_get_screen_ctm
}

///|
extern "js" fn ffi_get_required_extensions(s : @js.Value) -> String = "(self) => self.requiredExtensions"

///|
extern "js" fn ffi_get_system_language(s : @js.Value) -> SVGStringList = "(self) => self.systemLanguage"

///|
extern "js" fn ffi_get_transform(s : @js.Value) -> SVGAnimatedTransformList = "(self) => self.transform"

///|
extern "js" fn ffi_get_bbox(s : @js.Value) -> DOMRect = "(self) => self.getBBox()"

///|
extern "js" fn ffi_get_ctm(s : @js.Value) -> DOMMatrix = "(self) => self.getCTM()"

///|
extern "js" fn ffi_get_screen_ctm(s : @js.Value) -> DOMMatrix = "(self) => self.getScreenCTM()"
