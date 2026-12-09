///|
#pending_deprecated("Use answer instead")
fn old_answer() -> Int32 {
  42
}

///|
test {
  inspect(old_answer(), content="42")
}
