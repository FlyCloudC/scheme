///|
using @symbol {type Symbol}

///|
#derive(Debug)
pub(all) suberror SchemeException {
  UndefineVar(Symbol)
  CallNonProcedure
  ArgumentCount
  TypeError(Int32)
  InvalidArgument(Int32)
  DevideZero
}

///|
pub struct Closure {
  env : Environment
  parm_names : FixedArray[Symbol]
  body : Inst
  name : Symbol?
}

///|
pub(all) enum Primitive {
  Normal(name~ : Symbol, (FixedArray[Value]) -> Value raise SchemeException)
  CallCC
  Apply
}

///|
pub(all) enum Value {
  Nil
  True
  False
  Pair(Value, Value)
  Int(Int32)
  Double(Double)
  Symbol(Symbol)
  String(String)
  Vector(FixedArray[Value])
  Primitive(Primitive)
  Closure(Closure)
  Continuation(Frame?)
}

///|
pub(all) struct Environment {
  binds : @hashmap.HashMap[Symbol, Value]
  next : Environment?
  closure : Closure?
}

///|
#derive(Debug)
pub enum CoreForm {
  SelfEval(Value)
  Var(Symbol)
  Quote(Value)
  Lambda(FixedArray[Symbol], CoreForm)
  Begin(FixedArray[CoreForm], CoreForm)
  If(CoreForm, CoreForm, CoreForm?)
  Apply(CoreForm, FixedArray[CoreForm])
  Set(Symbol, CoreForm)
  Define(Symbol, CoreForm)
}

// -----------------------------
// |            VM             |
// -----------------------------

///|
pub enum Inst {
  Const(Value, Inst)
  Refer(Symbol, Inst)
  Return
  Close(FixedArray[Symbol], Inst, Symbol?, Inst)
  Branch(Inst, Inst)
  Save(Inst, Inst)
  Args(Int32, Inst)
  Push(Int32, Inst)
  Apply
  Set(Symbol, Inst)
  Define(Symbol, Inst)
}

///|
pub(all) struct VM {
  mut acc : Value
  mut next : Inst
  mut env : Environment
  mut rib : FixedArray[Value]
  mut stack : Frame?
}

///|
pub struct Frame {
  ret : Inst
  env : Environment
  rib : FixedArray[Value]
  stack : Frame?
}

// -----------------------------
// |          Parse            |
// -----------------------------

///|
using @tokenizer {type Token}

///|
#derive(Debug)
pub suberror ParseException {
  UnexpectedToken(Token)
  MoreThanOneAfterDot(Token)
  UnexpectedEndOfInput
  ReadException(@tokenizer.ReadException)
}
