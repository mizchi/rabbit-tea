///|
#external
type Event

///|
fn[A, B] js_identity(a : A) -> B {
  @js.Value::cast_from(a).cast()
}

///|
pub trait IsEvent: @js.Cast {
  fn target(Self) -> EventTarget = _
  fn prevent_default(Self) -> Unit = _
  fn stop_propagation(Self) -> Unit = _
  fn as_event(Self) -> Event = _
  fn to_ui_event(Self) -> UIEvent? = _
  fn to_clipboard_event(Self) -> ClipboardEvent? = _
  fn to_mouse_event(Self) -> MouseEvent? = _
  fn to_input_event(Self) -> InputEvent? = _
  fn to_focus_event(Self) -> FocusEvent? = _
  fn to_keyboard_event(Self) -> KeyboardEvent? = _
  fn to_animation_event(Self) -> AnimationEvent? = _
  fn to_before_unload_event(Self) -> BeforeUnloadEvent? = _
  fn to_blob_event(Self) -> BlobEvent? = _
  fn to_close_event(Self) -> CloseEvent? = _
  fn to_composition_event(Self) -> CompositionEvent? = _
  fn to_custom_event(Self) -> CustomEvent? = _
  fn to_drag_event(Self) -> DragEvent? = _
  fn to_wheel_event(Self) -> WheelEvent? = _
}

///|
pub impl IsEvent for Event

///|
pub impl @js.Cast for Event with fn into(value) {
  (value |> ffi_to_event).to_option()
}

///|
pub impl @js.Cast for Event with fn from(value) {
  value |> js_identity
}

///|
impl IsEvent with fn target(s) {
  s |> js_identity |> ffi_event_target
}

///|
impl IsEvent with fn prevent_default(s) {
  s.as_event() |> ffi_event_prevent_default
}

///|
impl IsEvent with fn stop_propagation(s) {
  s.as_event() |> ffi_event_stop_propagation
}

///|
impl IsEvent with fn as_event(s) {
  js_identity(s)
}

///|
impl IsEvent with fn to_ui_event(s) {
  (s |> js_identity |> ffi_to_ui_event).to_option()
}

///|
impl IsEvent with fn to_clipboard_event(s) {
  (s |> js_identity |> ffi_to_clipboard_event).to_option()
}

///|
impl IsEvent with fn to_mouse_event(s) {
  (s |> js_identity |> ffi_to_mouse_event).to_option()
}

///|
impl IsEvent with fn to_input_event(s) {
  (s |> js_identity |> ffi_to_input_event).to_option()
}

///|
impl IsEvent with fn to_focus_event(s) {
  (s |> js_identity |> ffi_to_focus_event).to_option()
}

///|
impl IsEvent with fn to_keyboard_event(s) {
  (s |> js_identity |> ffi_to_keyboard_event).to_option()
}

///|
impl IsEvent with fn to_animation_event(s) {
  (s |> js_identity |> ffi_to_animation_event).to_option()
}

///|
impl IsEvent with fn to_before_unload_event(s) {
  (s |> js_identity |> ffi_to_before_unload_event).to_option()
}

///|
impl IsEvent with fn to_blob_event(s) {
  (s |> js_identity |> ffi_to_blob_event).to_option()
}

///|
impl IsEvent with fn to_close_event(s) {
  (s |> js_identity |> ffi_to_close_event).to_option()
}

///|
impl IsEvent with fn to_composition_event(s) {
  (s |> js_identity |> ffi_to_composition_event).to_option()
}

///|
impl IsEvent with fn to_custom_event(s) {
  (s |> js_identity |> ffi_to_custom_event).to_option()
}

///|
impl IsEvent with fn to_drag_event(s) {
  (s |> js_identity |> ffi_to_drag_event).to_option()
}

///|
impl IsEvent with fn to_wheel_event(s) {
  (s |> js_identity |> ffi_to_wheel_event).to_option()
}

///|
extern "js" fn ffi_event_target(x : @js.Value) -> EventTarget = "(self) => self.target"

///|
extern "js" fn ffi_to_ui_event(x : @js.Value) -> @js.Nullable[UIEvent] =
  #| (x) => x instanceof UIEvent ? x : null

///|
extern "js" fn ffi_to_clipboard_event(
  x : @js.Value,
) -> @js.Nullable[ClipboardEvent] =
  #| (x) => x instanceof ClipboardEvent ? x : null

///|
extern "js" fn ffi_event_prevent_default(x : Event) = "(self) => self.preventDefault()"

///|
extern "js" fn ffi_event_stop_propagation(x : Event) = "(self) => self.stopPropagation()"

///|
extern "js" fn ffi_to_mouse_event(x : @js.Value) -> @js.Nullable[MouseEvent] =
  #| (e) => e instanceof MouseEvent ? e : null

///|
extern "js" fn ffi_to_input_event(x : @js.Value) -> @js.Nullable[InputEvent] =
  #| (e) => e instanceof InputEvent ? e : null

///|
extern "js" fn ffi_to_focus_event(x : @js.Value) -> @js.Nullable[FocusEvent] =
  #| (e) => e instanceof FocusEvent ? e : null

///|
extern "js" fn ffi_to_keyboard_event(
  x : @js.Value,
) -> @js.Nullable[KeyboardEvent] =
  #| (e) => e instanceof KeyboardEvent ? e : null

///|
extern "js" fn ffi_to_animation_event(
  x : @js.Value,
) -> @js.Nullable[AnimationEvent] =
  #| (e) => e instanceof AnimationEvent ? e : null

///|
extern "js" fn ffi_to_before_unload_event(
  x : @js.Value,
) -> @js.Nullable[BeforeUnloadEvent] =
  #| (e) => e instanceof BeforeUnloadEvent ? e : null

///|
extern "js" fn ffi_to_blob_event(x : @js.Value) -> @js.Nullable[BlobEvent] =
  #| (e) => e instanceof BlobEvent ? e : null

///|
extern "js" fn ffi_to_close_event(x : @js.Value) -> @js.Nullable[CloseEvent] =
  #| (e) => e instanceof CloseEvent ? e : null

///|
extern "js" fn ffi_to_composition_event(
  x : @js.Value,
) -> @js.Nullable[CompositionEvent] =
  #| (e) => e instanceof CompositionEvent ? e : null

///|
extern "js" fn ffi_to_custom_event(x : @js.Value) -> @js.Nullable[CustomEvent] =
  #| (e) => e instanceof CustomEvent ? e : null

///|
extern "js" fn ffi_to_drag_event(x : @js.Value) -> @js.Nullable[DragEvent] =
  #| (e) => e instanceof DragEvent ? e : null

///|
extern "js" fn ffi_to_wheel_event(x : @js.Value) -> @js.Nullable[WheelEvent] =
  #| (e) => e instanceof WheelEvent ? e : null

///|
extern "js" fn ffi_to_event(x : @js.Value) -> @js.Nullable[Event] =
  #| (e) => e instanceof Event ? e : null

///|
pub extend Event with IsEvent::{prevent_default, stop_propagation}

///|
pub extend Event with IsEvent::{target, to_mouse_event, to_ui_event}
