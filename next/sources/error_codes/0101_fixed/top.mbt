///|
#unsafe
fn divide_nonzero(value : Int32, divisor : Int32) -> Int32 {
  value / divisor
}

///|
#trust_unsafe
test {
  let result = divide_nonzero(10, 2)
  inspect(result, content="5")
}
