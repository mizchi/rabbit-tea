///|
#external
type UIEvent

///|
pub trait IsUIEvent: IsEvent {
  fn as_ui_event(Self) -> UIEvent = _
}

///|
impl IsUIEvent with fn as_ui_event(s) {
  s |> js_identity
}

///|
pub impl IsEvent for UIEvent

///|
pub impl IsUIEvent for UIEvent

///|
pub impl @js.Cast for UIEvent with fn into(value) {
  (value |> ffi_to_ui_event).to_option()
}

///|
pub impl @js.Cast for UIEvent with fn from(value) {
  value |> js_identity
}

///|
pub extend UIEvent with IsEvent::{to_mouse_event}
