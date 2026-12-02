// start derive hash struct
#derive(Hash, Eq)
struct DeriveHash {
  x : Int32
  y : String?
}

pub extend DeriveHash with Hash::{hash, hash_combine}

pub extend DeriveHash with Eq::{not_equal, equal}

test "derive hash struct" {
  let hs = @hashset.HashSet([])
  hs.insert(DeriveHash::{ x: 123, y: None })
  hs.insert(DeriveHash::{ x: 123, y: None })
  @test.assert_eq(hs.length(), 1)
  hs.insert(DeriveHash::{ x: 123, y: Some("456") })
  @test.assert_eq(hs.length(), 2)
}
// end derive hash struct
