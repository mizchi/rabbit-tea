///|
pub using @legacy_html {type Html}

///|
pub type T[Message] = Html[Message]

///| 
// fn[Msg] node(
//   tag : String,
//   attributes : Array[Attribute[Msg]],
//   children : Array[Html[Msg]]
// ) -> Html[Msg] {
//   @vdom.node(tag, attributes.map(attr => attr.0), children.map(child => child.0))
// }

///|
fn[M] make_node(
  tag : String,
  positional~ : Array[Attribute[M]],
  optional~ : Array[Attribute[M]?],
  children : Array[Html[M]],
) -> Html[M] {
  let attrs = [
    ..optional.iter().filter_map(x => x).map(attr => attr.0),
    ..positional.iter().map(attr => attr.0),
  ]
  @vdom.node(tag, attrs, children.map(child => child.0))
}

///|
/// Represents an empty element
pub fn[M] nothing() -> Html[M] {
  @vdom.nothing()
}

///|
pub fn[Msg] text(str : String) -> Html[Msg] {
  @vdom.text(str)
}
