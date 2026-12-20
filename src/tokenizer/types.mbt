///|
#derive(Debug)
pub suberror ReadException {
  UnterminatedString(StringView)
  InvalidStringEscaping(StringView)
  InvalidAfterSharp(StringView)
}

///|
#derive(Debug, Eq)
pub(all) enum Token {
  /// (
  Lp
  /// )
  Rp
  /// #(
  SLp
  /// '
  Quote
  /// .
  Dot
  /// #t
  ST
  /// #f
  SF
  Int(Int32)
  Double(Double)
  Symbol(String)
  String(String)
}
