///|
#external
type MouseEvent

///|
pub trait IsMouseEvent: IsUIEvent {
  fn as_mouse_event(Self) -> MouseEvent = _
  fn get_alt_key(Self) -> Bool = _
  fn get_button(Self) -> Int32 = _
  fn get_buttons(Self) -> Int32 = _
  fn get_client_x(Self) -> Int32 = _
  fn get_client_y(Self) -> Int32 = _
  fn get_ctrl_key(Self) -> Bool = _
  fn get_meta_key(Self) -> Bool = _
  fn get_movement_x(Self) -> Int32 = _
  fn get_movement_y(Self) -> Int32 = _
  fn get_offset_x(Self) -> Int32 = _
  fn get_offset_y(Self) -> Int32 = _
  fn get_page_x(Self) -> Int32 = _
  fn get_page_y(Self) -> Int32 = _
  fn get_related_target(Self) -> EventTarget = _
  fn get_screen_x(Self) -> Int32 = _
  fn get_screen_y(Self) -> Int32 = _
  fn get_shift_key(Self) -> Bool = _
  fn get_x(Self) -> Int32 = _
  fn get_y(Self) -> Int32 = _
  fn get_modifier_state(Self) -> Int32 = _
}

///|
pub impl IsEvent for MouseEvent

///|
pub impl IsUIEvent for MouseEvent

///|
pub impl IsMouseEvent for MouseEvent

///|
pub impl @js.Cast for MouseEvent with fn into(value) {
  (value |> ffi_to_mouse_event).to_option()
}

///|
pub impl @js.Cast for MouseEvent with fn from(value) {
  value |> js_identity
}

///|
impl IsMouseEvent with fn as_mouse_event(s) {
  s |> js_identity
}

///|
impl IsMouseEvent with fn get_alt_key(s) {
  s |> js_identity |> ffi_mouse_event_alt_key
}

///|
impl IsMouseEvent with fn get_button(s) {
  s |> js_identity |> ffi_mouse_event_button
}

///|
impl IsMouseEvent with fn get_buttons(s) {
  s |> js_identity |> ffi_mouse_event_buttons
}

///|
impl IsMouseEvent with fn get_client_x(s) {
  s |> js_identity |> ffi_mouse_event_client_x
}

///|
impl IsMouseEvent with fn get_client_y(s) {
  s |> js_identity |> ffi_mouse_event_client_y
}

///|
impl IsMouseEvent with fn get_ctrl_key(s) {
  s |> js_identity |> ffi_mouse_event_ctrl_key
}

///|
impl IsMouseEvent with fn get_meta_key(s) {
  s |> js_identity |> ffi_mouse_event_meta_key
}

///|
impl IsMouseEvent with fn get_movement_x(s) {
  s |> js_identity |> ffi_mouse_event_movement_x
}

///|
impl IsMouseEvent with fn get_movement_y(s) {
  s |> js_identity |> ffi_mouse_event_movement_y
}

///|
impl IsMouseEvent with fn get_offset_x(s) {
  s |> js_identity |> ffi_mouse_event_offset_x
}

///|
impl IsMouseEvent with fn get_offset_y(s) {
  s |> js_identity |> ffi_mouse_event_offset_y
}

///|
impl IsMouseEvent with fn get_page_x(s) {
  s |> js_identity |> ffi_mouse_event_page_x
}

///|
impl IsMouseEvent with fn get_page_y(s) {
  s |> js_identity |> ffi_mouse_event_page_y
}

///|
impl IsMouseEvent with fn get_related_target(s) {
  s |> js_identity |> ffi_mouse_event_related_target
}

///|
impl IsMouseEvent with fn get_screen_x(s) {
  s |> js_identity |> ffi_mouse_event_screen_x
}

///|
impl IsMouseEvent with fn get_screen_y(s) {
  s |> js_identity |> ffi_mouse_event_screen_y
}

///|
impl IsMouseEvent with fn get_shift_key(s) {
  s |> js_identity |> ffi_mouse_event_shift_key
}

///|
impl IsMouseEvent with fn get_x(s) {
  s |> js_identity |> ffi_mouse_event_x
}

///|
impl IsMouseEvent with fn get_y(s) {
  s |> js_identity |> ffi_mouse_event_y
}

///|
impl IsMouseEvent with fn get_modifier_state(s) {
  s |> js_identity |> ffi_mouse_event_modifier_state
}

///|
extern "js" fn ffi_mouse_event_screen_x(e : @js.Value) -> Int32 = "(e) => e.screenX"

///|
extern "js" fn ffi_mouse_event_screen_y(e : @js.Value) -> Int32 = "(e) => e.screenY"

///|
extern "js" fn ffi_mouse_event_client_x(e : @js.Value) -> Int32 = "(e) => e.clientX"

///|
extern "js" fn ffi_mouse_event_client_y(e : @js.Value) -> Int32 = "(e) => e.clientY"

///|
extern "js" fn ffi_mouse_event_offset_x(e : @js.Value) -> Int32 = "(e) => e.offsetX"

///|
extern "js" fn ffi_mouse_event_offset_y(e : @js.Value) -> Int32 = "(e) => e.offsetY"

///|
extern "js" fn ffi_mouse_event_ctrl_key(e : @js.Value) -> Bool = "(e) => e.ctrlKey"

///|
extern "js" fn ffi_mouse_event_shift_key(e : @js.Value) -> Bool = "(e) => e.shiftKey"

///|
extern "js" fn ffi_mouse_event_alt_key(e : @js.Value) -> Bool = "(e) => e.altKey"

///|
extern "js" fn ffi_mouse_event_meta_key(e : @js.Value) -> Bool = "(e) => e.metaKey"

///|
extern "js" fn ffi_mouse_event_button(e : @js.Value) -> Int32 = "(e) => e.button"

///|
extern "js" fn ffi_mouse_event_buttons(e : @js.Value) -> Int32 = "(e) => e.buttons"

///|
extern "js" fn ffi_mouse_event_movement_x(e : @js.Value) -> Int32 = "(e) => e.movementX"

///|
extern "js" fn ffi_mouse_event_movement_y(e : @js.Value) -> Int32 = "(e) => e.movementY"

///|
extern "js" fn ffi_mouse_event_page_x(e : @js.Value) -> Int32 = "(e) => e.pageX"

///|
extern "js" fn ffi_mouse_event_page_y(e : @js.Value) -> Int32 = "(e) => e.pageY"

///|
extern "js" fn ffi_mouse_event_related_target(e : @js.Value) -> EventTarget = "(e) => e.relatedTarget"

///|
extern "js" fn ffi_mouse_event_x(e : @js.Value) -> Int32 = "(e) => e.x"

///|
extern "js" fn ffi_mouse_event_y(e : @js.Value) -> Int32 = "(e) => e.y"

///|
extern "js" fn ffi_mouse_event_modifier_state(e : @js.Value) -> Int32 = "(e) => e.getModifierState()"

///|
pub extend MouseEvent with IsMouseEvent::{
  get_client_x,
  get_client_y,
  get_ctrl_key,
  get_meta_key,
  get_offset_x,
  get_offset_y,
  get_screen_x,
  get_screen_y,
}
