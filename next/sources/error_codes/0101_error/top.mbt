///|
#unsafe
fn divide_nonzero(value : Int32, divisor : Int32) -> Int32 {
  value / divisor
}

///|
test {
  inspect(divide_nonzero(10, 2), content="5")
}
