///|
/// https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement
#external
type HTMLElement

///|
#external
type ElementInternals

///|
#external
type EditContext

///|
pub trait IsHtmlElement: IsElement {
  fn as_html_element(Self) -> HTMLElement = _
  // Properties
  fn get_access_key(Self) -> String = _
  fn set_access_key(Self, String) -> Unit = _
  fn get_access_key_label(Self) -> String = _
  fn get_anchor_element(Self) -> Element? = _
  fn get_attribute_style_map(Self) -> StylePropertyMap = _
  fn get_auto_capitalize(Self) -> String = _
  fn set_auto_capitalize(Self, String) -> Unit = _
  fn get_auto_focus(Self) -> Bool = _
  fn set_auto_focus(Self, Bool) -> Unit = _
  fn get_auto_correct(Self) -> Bool = _
  fn set_auto_correct(Self, Bool) -> Unit = _
  fn get_content_editable(Self) -> String = _
  fn set_content_editable(Self, String) -> Unit = _
  fn get_dataset(Self) -> DOMStringMap = _
  fn get_dir(Self) -> String = _
  fn set_dir(Self, String) -> Unit = _
  fn get_draggable(Self) -> Bool = _
  fn set_draggable(Self, Bool) -> Unit = _
  fn get_edit_context(Self) -> EditContext? = _
  fn set_edit_context(Self, EditContext?) -> Unit = _
  fn get_enter_key_hint(Self) -> String = _
  fn set_enter_key_hint(Self, String) -> Unit = _
  fn get_hidden(Self) -> @js.Value = _
  fn set_hidden(Self, @js.Value) -> Unit = _
  fn get_inert(Self) -> Bool = _
  fn set_inert(Self, Bool) -> Unit = _
  fn get_inner_text(Self) -> String = _
  fn set_inner_text(Self, String) -> Unit = _
  fn get_input_mode(Self) -> String = _
  fn set_input_mode(Self, String) -> Unit = _
  fn get_is_content_editable(Self) -> Bool = _
  fn get_lang(Self) -> String = _
  fn set_lang(Self, String) -> Unit = _
  fn get_nonce(Self) -> String = _
  fn set_nonce(Self, String) -> Unit = _
  fn get_offset_height(Self) -> Double = _
  fn get_offset_left(Self) -> Double = _
  fn get_offset_parent(Self) -> Element? = _
  fn get_offset_top(Self) -> Double = _
  fn get_offset_width(Self) -> Double = _
  fn get_outer_text(Self) -> String = _
  fn set_outer_text(Self, String) -> Unit = _
  fn get_popover(Self) -> String? = _
  fn set_popover(Self, String?) -> Unit = _
  fn get_spellcheck(Self) -> Bool = _
  fn set_spellcheck(Self, Bool) -> Unit = _
  fn get_style(Self) -> CSSStyleDeclaration = _
  fn set_style_declaration(Self, CSSStyleDeclaration) -> Unit = _
  fn get_tab_index(Self) -> Int32 = _
  fn set_tab_index(Self, Int32) -> Unit = _
  fn get_title(Self) -> String = _
  fn set_title(Self, String) -> Unit = _
  fn get_translate(Self) -> Bool = _
  fn set_translate(Self, Bool) -> Unit = _
  fn get_virtual_keyboard_policy(Self) -> String = _
  fn set_virtual_keyboard_policy(Self, String) -> Unit = _
  fn get_writing_suggestions(Self) -> String = _
  fn set_writing_suggestions(Self, String) -> Unit = _

  // Methods
  fn attach_internals(Self) -> ElementInternals = _
  fn blur(Self) -> Unit = _
  fn click(Self) -> Unit = _
  fn focus(Self) -> Unit = _
  fn hide_popover(Self) -> Unit = _
  fn show_popover(Self) -> Unit = _
  fn toggle_popover(Self, Bool?) -> Bool = _
}

///|
pub impl IsEventTarget for HTMLElement

///|
pub impl @js.Cast for HTMLElement with fn into(value) {
  (value |> ffi_to_html_element).to_option()
}

///|
pub impl @js.Cast for HTMLElement with fn from(value) {
  value |> js_identity
}

///|
pub impl IsNode for HTMLElement

///|
pub impl IsElement for HTMLElement

///|
pub impl IsHtmlElement for HTMLElement

///|
impl IsHtmlElement with fn as_html_element(s) {
  js_identity(s)
}

///|
impl IsHtmlElement with fn get_access_key(s) {
  ffi_html_element_get_access_key(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_access_key(s, value) {
  ffi_html_element_set_access_key(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_access_key_label(s) {
  ffi_html_element_get_access_key_label(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_anchor_element(s) {
  ffi_html_element_get_anchor_element(s.as_html_element()).to_option()
}

///|
impl IsHtmlElement with fn get_attribute_style_map(s) {
  ffi_html_element_get_attribute_style_map(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_auto_capitalize(s) {
  ffi_html_element_get_autocapitalize(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_auto_capitalize(s, value) {
  ffi_html_element_set_autocapitalize(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_auto_focus(s) {
  ffi_html_element_get_autofocus(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_auto_focus(s, value) {
  ffi_html_element_set_autofocus(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_auto_correct(s) {
  ffi_html_element_get_autocorrect(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_auto_correct(s, value) {
  ffi_html_element_set_autocorrect(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_content_editable(s) {
  ffi_html_element_get_content_editable(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_content_editable(s, value) {
  ffi_html_element_set_content_editable(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_dataset(s) {
  ffi_html_element_get_dataset(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_dir(s) {
  ffi_html_element_get_dir(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_dir(s, value) {
  ffi_html_element_set_dir(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_draggable(s) {
  ffi_html_element_get_draggable(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_draggable(s, value) {
  ffi_html_element_set_draggable(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_edit_context(s) {
  ffi_html_element_get_edit_context(s.as_html_element()).to_option()
}

///|
impl IsHtmlElement with fn set_edit_context(s, value) {
  ffi_html_element_set_edit_context(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_enter_key_hint(s) {
  ffi_html_element_get_enter_key_hint(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_enter_key_hint(s, value) {
  ffi_html_element_set_enter_key_hint(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_hidden(s) {
  ffi_html_element_get_hidden(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_hidden(s, value) {
  ffi_html_element_set_hidden(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_inert(s) {
  ffi_html_element_get_inert(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_inert(s, value) {
  ffi_html_element_set_inert(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_inner_text(s) {
  ffi_html_element_get_inner_text(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_inner_text(s, value) {
  ffi_html_element_set_inner_text(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_input_mode(s) {
  ffi_html_element_get_input_mode(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_input_mode(s, value) {
  ffi_html_element_set_input_mode(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_is_content_editable(s) {
  ffi_html_element_get_is_content_editable(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_lang(s) {
  ffi_html_element_get_lang(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_lang(s, value) {
  ffi_html_element_set_lang(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_nonce(s) {
  ffi_html_element_get_nonce(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_nonce(s, value) {
  ffi_html_element_set_nonce(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_offset_height(s) {
  ffi_html_element_get_offset_height(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_offset_left(s) {
  ffi_html_element_get_offset_left(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_offset_parent(s) {
  ffi_html_element_get_offset_parent(s.as_html_element()).to_option()
}

///|
impl IsHtmlElement with fn get_offset_top(s) {
  ffi_html_element_get_offset_top(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_offset_width(s) {
  ffi_html_element_get_offset_width(s.as_html_element())
}

///|
impl IsHtmlElement with fn get_outer_text(s) {
  ffi_html_element_get_outer_text(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_outer_text(s, value) {
  ffi_html_element_set_outer_text(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_popover(s) {
  ffi_html_element_get_popover(s.as_html_element()).to_option()
}

///|
impl IsHtmlElement with fn set_popover(s, value) {
  ffi_html_element_set_popover(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_spellcheck(s) {
  ffi_html_element_get_spellcheck(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_spellcheck(s, value) {
  ffi_html_element_set_spellcheck(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_style(s) {
  ffi_html_element_get_style(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_style_declaration(s, value) {
  ffi_html_element_set_style_declaration(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_tab_index(s) {
  ffi_html_element_get_tab_index(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_tab_index(s, value) {
  ffi_html_element_set_tab_index(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_title(s) {
  ffi_html_element_get_title(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_title(s, value) {
  ffi_html_element_set_title(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_translate(s) {
  ffi_html_element_get_translate(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_translate(s, value) {
  ffi_html_element_set_translate(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_virtual_keyboard_policy(s) {
  ffi_html_element_get_virtual_keyboard_policy(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_virtual_keyboard_policy(s, value) {
  ffi_html_element_set_virtual_keyboard_policy(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn get_writing_suggestions(s) {
  ffi_html_element_get_writing_suggestions(s.as_html_element())
}

///|
impl IsHtmlElement with fn set_writing_suggestions(s, value) {
  ffi_html_element_set_writing_suggestions(s.as_html_element(), value)
}

///|
impl IsHtmlElement with fn attach_internals(s) {
  ffi_html_element_attach_internals(s.as_html_element())
}

///|
impl IsHtmlElement with fn blur(s) {
  ffi_html_element_blur(s.as_html_element())
}

///|
impl IsHtmlElement with fn click(s) {
  ffi_html_element_click(s.as_html_element())
}

///|
impl IsHtmlElement with fn focus(s) {
  ffi_html_element_focus(s.as_html_element())
}

///|
impl IsHtmlElement with fn hide_popover(s) {
  ffi_html_element_hide_popover(s.as_html_element())
}

///|
impl IsHtmlElement with fn show_popover(s) {
  ffi_html_element_show_popover(s.as_html_element())
}

///|
impl IsHtmlElement with fn toggle_popover(s, force) {
  ffi_html_element_toggle_popover(s.as_html_element(), force)
}

///|
extern "js" fn ffi_html_element_get_access_key(s : HTMLElement) -> String = "(s) => s.accessKey"

///|
extern "js" fn ffi_html_element_set_access_key(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.accessKey = value"

///|
extern "js" fn ffi_html_element_get_access_key_label(s : HTMLElement) -> String = "(s) => s.accessKeyLabel"

///|
extern "js" fn ffi_html_element_get_anchor_element(
  s : HTMLElement,
) -> @js.Nullable[Element] = "(s) => s.anchorElement"

///|
extern "js" fn ffi_html_element_get_attribute_style_map(
  s : HTMLElement,
) -> StylePropertyMap = "(s) => s.attributeStyleMap"

///|
extern "js" fn ffi_html_element_get_autocapitalize(s : HTMLElement) -> String = "(s) => s.autocapitalize"

///|
extern "js" fn ffi_html_element_set_autocapitalize(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.autocapitalize = value"

///|
extern "js" fn ffi_html_element_get_autofocus(s : HTMLElement) -> Bool = "(s) => s.autofocus"

///|
extern "js" fn ffi_html_element_set_autofocus(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.autofocus = value"

///|
extern "js" fn ffi_html_element_get_autocorrect(s : HTMLElement) -> Bool = "(s) => s.autocorrect"

///|
extern "js" fn ffi_html_element_set_autocorrect(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.autocorrect = value"

///|
extern "js" fn ffi_html_element_get_content_editable(s : HTMLElement) -> String = "(s) => s.contentEditable"

///|
extern "js" fn ffi_html_element_set_content_editable(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.contentEditable = value"

///|
extern "js" fn ffi_html_element_get_dataset(s : HTMLElement) -> DOMStringMap = "(s) => s.dataset"

///|
extern "js" fn ffi_html_element_get_dir(s : HTMLElement) -> String = "(s) => s.dir"

///|
extern "js" fn ffi_html_element_set_dir(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.dir = value"

///|
extern "js" fn ffi_html_element_get_draggable(s : HTMLElement) -> Bool = "(s) => s.draggable"

///|
extern "js" fn ffi_html_element_set_draggable(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.draggable = value"

///|
extern "js" fn ffi_html_element_get_edit_context(
  s : HTMLElement,
) -> @js.Nullable[EditContext] = "(s) => s.editContext"

///|
extern "js" fn ffi_html_element_set_edit_context(
  s : HTMLElement,
  value : EditContext?,
) -> Unit = "(s, value) => s.editContext = value"

///|
extern "js" fn ffi_html_element_get_enter_key_hint(s : HTMLElement) -> String = "(s) => s.enterKeyHint"

///|
extern "js" fn ffi_html_element_set_enter_key_hint(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.enterKeyHint = value"

///|
extern "js" fn ffi_html_element_get_hidden(s : HTMLElement) -> @js.Value = "(s) => s.hidden"

///|
extern "js" fn ffi_html_element_set_hidden(
  s : HTMLElement,
  value : @js.Value,
) -> Unit = "(s, value) => s.hidden = value"

///|
extern "js" fn ffi_html_element_get_inert(s : HTMLElement) -> Bool = "(s) => s.inert"

///|
extern "js" fn ffi_html_element_set_inert(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.inert = value"

///|
extern "js" fn ffi_html_element_get_inner_text(s : HTMLElement) -> String = "(s) => s.innerText"

///|
extern "js" fn ffi_html_element_set_inner_text(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.innerText = value"

///|
extern "js" fn ffi_html_element_get_input_mode(s : HTMLElement) -> String = "(s) => s.inputMode"

///|
extern "js" fn ffi_html_element_set_input_mode(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.inputMode = value"

///|
extern "js" fn ffi_html_element_get_is_content_editable(
  s : HTMLElement,
) -> Bool = "(s) => s.isContentEditable"

///|
extern "js" fn ffi_html_element_get_lang(s : HTMLElement) -> String = "(s) => s.lang"

///|
extern "js" fn ffi_html_element_set_lang(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.lang = value"

///|
extern "js" fn ffi_html_element_get_nonce(s : HTMLElement) -> String = "(s) => s.nonce"

///|
extern "js" fn ffi_html_element_set_nonce(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.nonce = value"

///|
extern "js" fn ffi_html_element_get_offset_height(s : HTMLElement) -> Double = "(s) => s.offsetHeight"

///|
extern "js" fn ffi_html_element_get_offset_left(s : HTMLElement) -> Double = "(s) => s.offsetLeft"

///|
extern "js" fn ffi_html_element_get_offset_parent(
  s : HTMLElement,
) -> @js.Nullable[Element] = "(s) => s.offsetParent"

///|
extern "js" fn ffi_html_element_get_offset_top(s : HTMLElement) -> Double = "(s) => s.offsetTop"

///|
extern "js" fn ffi_html_element_get_offset_width(s : HTMLElement) -> Double = "(s) => s.offsetWidth"

///|
extern "js" fn ffi_html_element_get_outer_text(s : HTMLElement) -> String = "(s) => s.outerText"

///|
extern "js" fn ffi_html_element_set_outer_text(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.outerText = value"

///|
extern "js" fn ffi_html_element_get_popover(
  s : HTMLElement,
) -> @js.Nullable[String] = "(s) => s.popover"

///|
extern "js" fn ffi_html_element_set_popover(
  s : HTMLElement,
  value : String?,
) -> Unit = "(s, value) => s.popover = value"

///|
extern "js" fn ffi_html_element_get_spellcheck(s : HTMLElement) -> Bool = "(s) => s.spellcheck"

///|
extern "js" fn ffi_html_element_set_spellcheck(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.spellcheck = value"

///|
extern "js" fn ffi_html_element_get_style(
  s : HTMLElement,
) -> CSSStyleDeclaration = "(s) => s.style"

///|
extern "js" fn ffi_html_element_set_style_declaration(
  s : HTMLElement,
  value : CSSStyleDeclaration,
) -> Unit = "(s, value) => s.style = value"

///|
extern "js" fn ffi_html_element_get_tab_index(s : HTMLElement) -> Int32 = "(s) => s.tabIndex"

///|
extern "js" fn ffi_html_element_set_tab_index(
  s : HTMLElement,
  value : Int32,
) -> Unit = "(s, value) => s.tabIndex = value"

///|
extern "js" fn ffi_html_element_get_title(s : HTMLElement) -> String = "(s) => s.title"

///|
extern "js" fn ffi_html_element_set_title(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.title = value"

///|
extern "js" fn ffi_html_element_get_translate(s : HTMLElement) -> Bool = "(s) => s.translate"

///|
extern "js" fn ffi_html_element_set_translate(
  s : HTMLElement,
  value : Bool,
) -> Unit = "(s, value) => s.translate = value"

///|
extern "js" fn ffi_html_element_get_virtual_keyboard_policy(
  s : HTMLElement,
) -> String = "(s) => s.virtualKeyboardPolicy"

///|
extern "js" fn ffi_html_element_set_virtual_keyboard_policy(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.virtualKeyboardPolicy = value"

///|
extern "js" fn ffi_html_element_get_writing_suggestions(
  s : HTMLElement,
) -> String = "(s) => s.writingSuggestions"

///|
extern "js" fn ffi_html_element_set_writing_suggestions(
  s : HTMLElement,
  value : String,
) -> Unit = "(s, value) => s.writingSuggestions = value"

///|
extern "js" fn ffi_html_element_attach_internals(
  s : HTMLElement,
) -> ElementInternals = "(s) => s.attachInternals()"

///|
extern "js" fn ffi_html_element_blur(s : HTMLElement) -> Unit = "(s) => s.blur()"

///|
extern "js" fn ffi_html_element_click(s : HTMLElement) -> Unit = "(s) => s.click()"

///|
extern "js" fn ffi_html_element_focus(s : HTMLElement) -> Unit = "(s) => s.focus()"

///|
extern "js" fn ffi_html_element_hide_popover(s : HTMLElement) -> Unit = "(s) => s.hidePopover()"

///|
extern "js" fn ffi_html_element_show_popover(s : HTMLElement) -> Unit = "(s) => s.showPopover()"

///|
extern "js" fn ffi_html_element_toggle_popover(
  s : HTMLElement,
  force : Bool?,
) -> Bool = "(s, force) => s.togglePopover(force)"

///|
pub extend HTMLElement with IsEventTarget::{to_html_dialog_element}

///|
pub extend HTMLElement with IsHtmlElement::{get_style}
