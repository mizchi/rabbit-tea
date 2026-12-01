///|
#warnings("-deprecated_syntax")
#derive(Show, Eq, Compare, Hash)
pub(all) enum Variant {
  Boolean(Bool)
  Integer(Int32)
  Floating(Double)
  String(String)
}
