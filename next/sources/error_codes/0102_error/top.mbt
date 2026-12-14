///|
pub struct Counter {
  priv value : Int32
}

///|
pub fn Counter::new() -> Counter {
  Counter::{ value: 0 }
}

///|
pub fn Counter::get(self : Counter) -> Int32 {
  self.value
}
