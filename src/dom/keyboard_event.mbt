///|
#external
type KeyboardEvent

///|
pub impl IsEvent for KeyboardEvent

///|
pub impl IsUIEvent for KeyboardEvent

///|
pub impl @js.Cast for KeyboardEvent with fn into(value) {
  (value |> ffi_to_keyboard_event).to_option()
}

///|
pub impl @js.Cast for KeyboardEvent with fn from(value) {
  value |> js_identity
}

///|
pub extern "js" fn KeyboardEvent::key(self : Self) -> String = "(e) => e.key"

///|
pub extern "js" fn KeyboardEvent::code(self : Self) -> String = "(e) => e.code"

///|
pub extern "js" fn KeyboardEvent::alt_key(self : Self) -> Bool = "(e) => e.altKey"

///|
pub extern "js" fn KeyboardEvent::ctrl_key(self : Self) -> Bool = "(e) => e.ctrlKey"

///|
pub extern "js" fn KeyboardEvent::shift_key(self : Self) -> Bool = "(e) => e.shiftKey"

///|
pub extern "js" fn KeyboardEvent::meta_key(self : Self) -> Bool = "(e) => e.metaKey"

///|
pub extern "js" fn KeyboardEvent::is_composing(self : Self) -> Bool = "(e) => e.isComposing"

///|
pub extern "js" fn KeyboardEvent::repeat(self : Self) -> Bool = "(e) => e.repeat"

///|
pub extern "js" fn KeyboardEvent::location(self : Self) -> Int32 = "(e) => e.location"

///|
pub const DOM_KEY_LOCATION_STANDARD : Int32 = 0x00

///|
pub const DOM_KEY_LOCATION_LEFT : Int32 = 0x01

///|
pub const DOM_KEY_LOCATION_RIGHT : Int32 = 0x02

///|
pub const DOM_KEY_LOCATION_NUMPAD : Int32 = 0x03
