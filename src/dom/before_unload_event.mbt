///|
/// https://developer.mozilla.org/en-US/docs/Web/API/BeforeUnloadEvent
type BeforeUnloadEvent

///|
pub impl IsEvent for BeforeUnloadEvent

///|
pub impl @js.Cast for BeforeUnloadEvent with fn into(value) {
  (value |> ffi_to_before_unload_event).to_option()
}

///|
pub impl @js.Cast for BeforeUnloadEvent with fn from(value) {
  value |> js_identity
}
