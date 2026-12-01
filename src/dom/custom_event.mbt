///|
/// https://developer.mozilla.org/en-US/docs/Web/API/CustomEvent
type CustomEvent

///|
pub impl IsEvent for CustomEvent

///|
pub impl @js.Cast for CustomEvent with fn into(value) {
  (value |> ffi_to_custom_event).to_option()
}

///|
pub impl @js.Cast for CustomEvent with fn from(value) {
  value |> js_identity
}

///|
pub extern "js" fn CustomEvent::new(
  type_ : String,
  detail~ : @js.Optional[@js.Value] = @js.Optional::undefined(),
) -> CustomEvent = "(type, detail) => new CustomEvent(type, { detail: detail })"

///|
pub extern "js" fn CustomEvent::get_detail(self : Self) -> @js.Value = "(e) => e.detail"
