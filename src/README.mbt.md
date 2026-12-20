# FlyCloudC/scheme

A Scheme interpreter implemented in Moonbit. It will be used for teaching purposes and not too many optimizations will be added. The understandability of the code is given top priority.

Reference: 

- [Three Implementation Models for Scheme](https://legacy.cs.indiana.edu/~dyb/papers/3imp.pdf) Chapter 3 The Heap-Based Model

- [Structure and Interpretation of Computer Programs](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book.html)

## example

```mbt check
///|
test {
  let env = @scheme.Environment::base()
  env.define_vars(@scheme.number_primitive)
  let code =
    #|(define (fact x)
    #|   (if (= x 0)
    #|       1                      ; base case
    #|       (* x (fact (- x 1))))) ; rec case
    #|(fact 5)
  let sexp : Array[@scheme.Value] = @scheme.parse(code)
  let program : Array[@scheme.CoreForm] = sexp.map(@scheme.Value::to_core_form)
  let inst : Array[@scheme.Inst] = program.map(@scheme.compile)

  // make VM, load "(define (fact x) ...)" and env
  let vm = @scheme.VM::new(inst=inst[0], env~)

  // run, add "fact" to env
  vm.run_to_halt()
  inspect(
    vm.env.lookup(@symbol.Symbol::of("fact")),
    content="#<procedure fact>",
  )

  // load and run "(fact 5)"
  vm.next = inst[1]
  vm.run_to_halt()
  inspect(vm.acc, content="120")
}
```
