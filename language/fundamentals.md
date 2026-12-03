# Fundamentals

## Built-in Data Structures

### Unit

`Unit` is a built-in type in MoonBit that represents the absence of a meaningful value. It has only one value, written as `()`. `Unit` is similar to `void` in languages like C/C++/Java, but unlike `void`, it is a real type and can be used anywhere a type is expected.

The `Unit` type is commonly used as the return type for functions that perform some action but do not produce a meaningful result:

```moonbit
fn print_hello() -> Unit {
  println("Hello, world!")
}
```

Unlike some other languages, MoonBit treats `Unit` as a first-class type, allowing it to be used in generics, stored in data structures, and passed as function arguments.

### Boolean

MoonBit has a built-in boolean type, which has two values: `true` and `false`. The boolean type is used in conditional expressions and control structures. Use `!` to negate a boolean value; `not(x)` is equivalent.

```moonbit
let a = true
let b = false
let c = a && b
let d = a || b
let e = !a
let f = !(a && b)
```

### Number

MoonBit have integer type and floating point type:

| type     | description                                       | example                    |
|----------|---------------------------------------------------|----------------------------|
| `Int16`  | 16-bit signed integer                             | `(42 : Int16)`             |
| `Int32`  | 32-bit signed integer                             | `42`                       |
| `Int64`  | 64-bit signed integer                             | `1000L`                    |
| `UInt16` | 16-bit unsigned integer                           | `(14 : UInt16)`            |
| `UInt32` | 32-bit unsigned integer                           | `14U`                      |
| `UInt64` | 64-bit unsigned integer                           | `14UL`                     |
| `Double` | 64-bit floating point, defined by IEEE754         | `3.14`                     |
| `Float`  | 32-bit floating point                             | `(3.14 : Float)`           |
| `BigInt` | represents numeric values larger than other types | `10000000000000000000000N` |

`Int` and `UInt` remain accepted as aliases of `Int32` and `UInt32`.
The formatter uses the explicit-width names `Int32` and `UInt32`.

Floating-point arithmetic and comparison operators follow IEEE semantics:
`-0.0 == 0.0`, and NaN is unequal to every value, including itself. The result
of `compare` involving NaN is unspecified; avoid NaN keys in hash tables.
For sorting or searching with NaN values, use `Float::total_compare` or
`Double::total_compare`. They place NaN before negative infinity, followed by
finite numbers in numeric order and positive infinity. Both zeros compare equal.

```moonbit
///|
test "total comparison with NaN" {
  let nan = 0.0 / 0.0
  assert_false(nan == nan)
  assert_eq(Double::total_compare(nan, -1.0 / 0.0), -1)
  assert_eq(Double::total_compare(nan, nan), 0)
  assert_eq(Double::total_compare(-0.0, 0.0), 0)
}
```

MoonBit also supports numeric literals, including decimal, binary, octal, and hexadecimal numbers.

To improve readability, you may place underscores in the middle of numeric literals such as `1_000_000`. Note that underscores can be placed anywhere within a number, not just every three digits.

- Decimal numbers can have underscore between the numbers.

  By default, an int literal is signed 32-bit number. For unsigned numbers, a postfix `U` is needed; for 64-bit numbers, a postfix `L` is needed.
  ```moonbit
  let a = 1234
  let b : Int32 = 1_000_000 + a
  let unsigned_num       : UInt32   = 4_294_967_295U
  let large_num          : Int64  = 9_223_372_036_854_775_807L
  let unsigned_large_num : UInt64 = 18_446_744_073_709_551_615UL
  ```
- A binary number has a leading zero followed by a letter "B", i.e. `0b`/`0B`.
  Note that the digits after `0b`/`0B` must be `0` or `1`.
  ```moonbit
  let bin = 0b110010
  let another_bin = 0B110010
  ```
- An octal number has a leading zero followed by a letter "O", i.e. `0o`/`0O`.
  Note that the digits after `0o`/`0O` must be in the range from `0` through `7`:
  ```moonbit
  let octal = 0o1234
  let another_octal = 0O1234
  ```
- A hexadecimal number has a leading zero followed by a letter "X", i.e. `0x`/`0X`.
  Note that the digits after the `0x`/`0X` must be in the range `0123456789ABCDEF`.
  ```moonbit
  let hex = 0XA
  let another_hex = 0xA_B_C
  ```
- A floating-point number literal is 64-bit floating-point number. To define a float, type annotation is needed.
  ```moonbit
  let double = 3.14 // Double
  let float : Float = 3.14
  let float2 = (3.14 : Float)
  ```

  A 64-bit floating-point number can also be defined using hexadecimal format:
  ```moonbit
  let hex_double = 0x1.2P3 // (1.0 + 2 / 16) * 2^(+3) == 9
  ```

When the expected type is known, MoonBit can automatically overload literal, and there is no need to specify the type of number via letter postfix:

```moonbit
let int : Int32 = 42
let uint : UInt32 = 42
let int64 : Int64 = 42
let double : Double = 42
let float : Float = 42
let bigint : BigInt = 42
```

#### SEE ALSO
[Overloaded Literals]()

### String

`String` holds a sequence of UTF-16 code units. You can use double quotes to create a string, or use `#|` to write a multi-line string.

```moonbit
let a = "兔rabbit"
debug_inspect(a.code_unit_at(0).to_char(), content="Some('兔')")
debug_inspect(a.code_unit_at(1).to_char(), content="Some('r')")
let b =
  #| Hello
  #| MoonBit\n
  #|
println(b)
```

```none
 Hello
 MoonBit\n

```

In double quotes string, a backslash followed by certain special characters forms an escape sequence:

| escape sequences       | description                                          |
|------------------------|------------------------------------------------------|
| `\n`, `\r`, `\t`, `\b` | New line, Carriage return, Horizontal tab, Backspace |
| `\\`                   | Backslash                                            |
| `\u5154` , `\u{1F600}` | Unicode escape sequence                              |

MoonBit supports string interpolation. It enables you to substitute variables within interpolated strings. This feature simplifies the process of constructing dynamic strings by directly embedding variable values into the text. Variables used for string interpolation must implement the [`Show` trait](https://docs.moonbitlang.com/en/latest/language/methods.html#builtin-traits).

```moonbit
let x = 42
println("The answer is \{x}")
```

#### NOTE
The interpolated expression can not contain newline, `{}` or `"`.

Multi-line strings can be defined using the leading `#|` or `$|`, where the former will keep the raw string and the latter will perform the escape and interpolation:

```moonbit
let lang = "MoonBit"
let raw =
  #| Hello
  #| ---
  #| \{lang}
  #| ---
let interp =
  $| Hello
  $| ---
  $| \{lang}
  $| ---
println(raw)
println(interp)
```

```none
 Hello
 ---
 \{lang}
 ---
 Hello
 ---
 MoonBit
 ---
```

Avoid mixing `$|` and `#|` within the same multi-line string; pick one style for the whole block.

The [VSCode extension](https://docs.moonbitlang.com/en/latest/toolchain/vscode/index.html#actions) includes an action that can turn pasted documents into a plain multi-line string and switch between plain text and MoonBit multi-line strings.

When the expected type is `String` , the array literal syntax is overloaded to
construct the `String` by specifying each character in the string.

```moonbit
test {
  let c : Char = '中'
  let s : String = [c, '文']
  inspect(s, content="中文")
}
```

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/string](https://mooncakes.io/docs/moonbitlang/core/string)

[Overloaded Literals]()

### Char

`Char` represents a Unicode code point.

```moonbit
let a : Char = 'A'
let b = '兔'
let zero = '\u{30}'
let zero = '\u0030'
```

Char literals can be overloaded to type `Int32` or `UInt16` when it is the expected type:

```moonbit
test {
  let s : String = "hello"
  let b : UInt16 = s.code_unit_at(0) // 'h'
  assert_eq(b, 'h') // 'h' is overloaded to UInt16
  let c : Int32 = '兔'
  // Not ok : exceed range
  // let d : UInt16 = '𠮷'
}
```

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/char](https://mooncakes.io/docs/moonbitlang/core/char)

[Overloaded Literals]()

### Byte(s)

A byte literal in MoonBit is either a single ASCII character or a single escape, have the form of `b'...'`. Byte literals are of type `Byte`. For example:

```moonbit
fn main {
  let b1 : Byte = b'a'
  println(b1.to_int())
  let b2 = b'\xff'
  println(b2.to_int())
}
```

```none
97
255
```

A `Bytes` is an immutable sequence of bytes. Similar to byte, bytes literals have the form of `b"..."`. For example:

```moonbit
test {
  let b1 : Bytes = b"abcd"
  let b2 = b"\x61\x62\x63\x64"
  assert_eq(b1, b2)
}
```

Bytes literals support interpolation with `b"...\{expression}"`. The
interpolated string is encoded as UTF-8 to produce `Bytes`:

```moonbit
test {
  let value = 42
  let bytes : Bytes = b"value=\{value}"
  assert_eq(bytes, b"value=42")
}
```

Template-write syntax also accepts interpolated Bytes literals.

The byte literal and bytes literal also support escape sequences, but different from those in string literals. The following table lists the supported escape sequences for byte and bytes literals:

| escape sequences       | description                                          |
|------------------------|------------------------------------------------------|
| `\n`, `\r`, `\t`, `\b` | New line, Carriage return, Horizontal tab, Backspace |
| `\\`                   | Backslash                                            |
| `\x41`                 | Hexadecimal escape sequence                          |
| `\o102`                | Octal escape sequence                                |

#### NOTE
You can use `@buffer.T` to construct bytes by writing various types of data. For example:

```moonbit
test "buffer 1" {
  let buf : @buffer.Buffer = Buffer()
  buf.write_bytesview(b"Hello")
  buf.write_byte(b'!')
  assert_eq(buf.contents(), b"Hello!")
}
```

Array literals can also be overloaded to construct a `Bytes` sequence by
specifying each byte in the sequence.

```moonbit
test {
  let b : Byte = b'\xFF'
  let bs : Bytes = [b, b'\x01']
  inspect(
    bs,
    content=(
      #|b"\xff\x01"
    ),
  )
}
```

#### SEE ALSO
API for `Byte`: [https://mooncakes.io/docs/moonbitlang/core/byte](https://mooncakes.io/docs/moonbitlang/core/byte)<br />
\\\\
API for `Bytes`: [https://mooncakes.io/docs/moonbitlang/core/bytes](https://mooncakes.io/docs/moonbitlang/core/bytes)<br />
\\\\
API for `@buffer.T`: [https://mooncakes.io/docs/moonbitlang/core/buffer](https://mooncakes.io/docs/moonbitlang/core/buffer)

[Overloaded Literals]()

#### Choosing a Byte Container

MoonBit has several byte-oriented container types. They are related, but they
serve different jobs:

| Type                 | Ownership / mutability   | Resizable   | Typical use                                                   |
|----------------------|--------------------------|-------------|---------------------------------------------------------------|
| `Bytes`              | owned, immutable         | no          | final byte payloads, API boundaries, serialized data          |
| `BytesView`          | borrowed, immutable view | no          | slicing or parsing existing bytes without copying             |
| `Array[Byte]`        | owned, mutable           | yes         | general-purpose mutable byte storage                          |
| `FixedArray[Byte]`   | owned, mutable           | no          | fixed-size working buffers                                    |
| `ArrayView[Byte]`    | borrowed array view      | no          | passing slices of array-backed byte storage without ownership |
| `MutArrayView[Byte]` | borrowed, mutable view   | no          | mutating borrowed array-backed byte storage in place          |
| `@buffer.Buffer`     | owned, mutable builder   | yes         | incrementally constructing bytes, then calling `contents()`   |

Two common distinctions matter:

- `Bytes` versus `BytesView`: owned immutable data versus a borrowed immutable slice.
- `Array[Byte]` versus `ArrayView[Byte]` / `MutArrayView[Byte]`: owned mutable storage versus borrowed readonly or mutable views over it.

`ReadOnlyArray[Byte]` and `MutArrayView[Byte]` are the corresponding read-only
and mutable view types when you need to express those constraints explicitly.
Pattern matching and bitstring parsing also work on these byte containers; see
[Array Pattern]() and [Bitstring Pattern]().

### Tuple

A tuple is a collection of finite values constructed using round brackets `()` with the elements separated by commas `,`. The order of elements matters; for example, `(1,true)` and `(true,1)` have different types. Here's an example:

```moonbit
fn main {
  fn pack(
    a : Bool,
    b : Int32,
    c : String,
    d : Double
  ) -> (Bool, Int32, String, Double) {
    (a, b, c, d)
  }

  let quad = pack(false, 100, "text", 3.14)
  let (bool_val, int_val, str, float_val) = quad
  println("\{bool_val} \{int_val} \{str} \{float_val}")
}
```

```none
false 100 text 3.14
```

Tuples can be accessed via pattern matching or index:

```moonbit
test {
  let t = (1, 2)
  let (x1, y1) = t
  let x2 = t.0
  let y2 = t.1
  assert_eq(x1, x2)
  assert_eq(y1, y2)
}
```

### Ref

A `Ref[T]` is a mutable reference containing a value `val` of type `T`.

It can be constructed using `{ val : x }`, and can be accessed using `ref.val`. See [struct]() for detailed explanation.

```moonbit
let a : Ref[Int32] = { val: 100 }

test {
  a.val = 200
  assert_eq(a.val, 200)
  a.val += 1
  assert_eq(a.val, 201)
}
```

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/ref](https://mooncakes.io/docs/moonbitlang/core/ref)

### Option and Result

`Option` and `Result` are the most common types to represent a possible error or failure in MoonBit.

- `Option[T]` represents a possibly missing value of type `T`. It can be abbreviated as `T?`.
- `Result[T, E]` represents either a value of type `T` or an error of type `E`.

See [enum]() for detailed explanation.

```moonbit
test {
  let a : Int32? = None
  let b : Option[Int32] = Some(42)
  let c : Result[Int32, String] = Ok(42)
  let d : Result[Int32, String] = Err("error")
  match a {
    Some(_) => assert_true(false)
    None => assert_true(true)
  }
  match d {
    Ok(_) => assert_true(false)
    Err(_) => assert_true(true)
  }
}
```

#### SEE ALSO
API for `Option`: [https://mooncakes.io/docs/moonbitlang/core/option](https://mooncakes.io/docs/moonbitlang/core/option)<br />
\\\\
API for `Result`: [https://mooncakes.io/docs/moonbitlang/core/result](https://mooncakes.io/docs/moonbitlang/core/result)

### Array

An array is a finite sequence of values constructed using square brackets `[]`, with elements separated by commas `,`. For example:

```moonbit
let numbers = [1, 2, 3, 4]
```

You can use `numbers[x]` to refer to the xth element. The index starts from zero.

```moonbit
test {
  let numbers = [1, 2, 3, 4]
  let a = numbers[2]
  numbers[3] = 5
  let b = a + numbers[3]
  assert_eq(b, 8)
}
```

There are `Array[T]` and `FixedArray[T]`. Views are provided by `ArrayView[T]`
and `MutArrayView[T]` (see below).

`Array[T]` can grow in size, while `FixedArray[T]` has a fixed size, thus it needs to be created with initial value.

#### WARNING
A common pitfall is creating `FixedArray` with the same initial value:

```moonbit
test {
  let two_dimension_array = FixedArray::make(10, FixedArray::make(10, 0))
  two_dimension_array[0][5] = 10
  assert_eq(two_dimension_array[5][5], 10)
}
```

This is because all the cells reference to the same object (the `FixedArray[Int32]` in this case). One should use `FixedArray::makei()` instead which creates an object for each index.

```moonbit
test {
  let two_dimension_array = FixedArray::makei(10, fn(_i) {
    FixedArray::make(10, 0)
  })
  two_dimension_array[0][5] = 10
  assert_eq(two_dimension_array[5][5], 0)
}
```

When the expected type is known, MoonBit can automatically overload array, otherwise
`Array[T]` is created:

```moonbit
let fixed_array_1 : FixedArray[Int32] = [1, 2, 3]

let fixed_array_2 = ([1, 2, 3] : FixedArray[Int32])

let array_3 : Array[Int32] = [1, 2, 3] // Array[Int32]
```

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/array](https://mooncakes.io/docs/moonbitlang/core/array)

[Overloaded Literals]()

#### ArrayView

Analogous to `slice` in other languages, the view is a reference to a
specific segment of collections. You can use `data[start:end]` to create a
view of array `data`, referencing elements from `start` to `end` (exclusive).
Both `start` and `end` indices can be omitted.

#### NOTE
`ArrayView` is an immutable data structure on its own, but the underlying
`Array` or `FixedArray` could be modified. For a mutable view, use
`MutArrayView[T]` via `data.mut_view(...)`.

```moonbit
test {
  let xs = [0, 1, 2, 3, 4, 5]
  let s1 : ArrayView[Int32] = xs[2:]
  @test.assert_eq(s1.to_owned(), [2, 3, 4, 5])
  @test.assert_eq(xs[:4].to_owned(), [0, 1, 2, 3])
  @test.assert_eq(xs[2:5].to_owned(), [2, 3, 4])
  @test.assert_eq(xs[:].to_owned(), [0, 1, 2, 3, 4, 5])
  let mv : MutArrayView[Int32] = xs.mut_view(start=1, end=3)
  mv[0] = 99
  inspect(xs[1], content="99")
}
```

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/array](https://mooncakes.io/docs/moonbitlang/core/array)

### Map

MoonBit provides a hash map data structure that preserves insertion order called `Map` in its standard library.
`Map`s can be created via a convenient literal syntax:

```moonbit
let map : Map[String, Int32] = { "x": 1, "y": 2, "z": 3 }
```

Currently keys in map literal syntax must be constant. `Map`s can also be destructed elegantly with pattern matching, see [Map Pattern]().

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/builtin#Map](https://mooncakes.io/docs/moonbitlang/core/builtin#Map)

[Overloaded Literals]()

### Json

`Json` and `ToJson` are defined in `moonbitlang/core/json`. To convert a value,
use `Json(value)` or `ToJson::to_json(value)`; do not assume every built-in type
provides a `.to_json()` method.

MoonBit supports convenient json handling by overloading literals.
When the expected type of an expression is `Json`, number, string, array and map literals can be directly used to create json data:

```moonbit
let moon_pkg_json_example : Json = {
  "import": ["moonbitlang/core/builtin", "moonbitlang/core/coverage"],
  "test-import": ["moonbitlang/core/random"],
}
```

Json values can be pattern matched too, see [Json Pattern]().

#### SEE ALSO
API: [https://mooncakes.io/docs/moonbitlang/core/json](https://mooncakes.io/docs/moonbitlang/core/json)

[Overloaded Literals]()

## Overloaded Literals

Overloaded literals allow you to use the same syntax to represent different types of values.

An empty `{}` literal is ambiguous: it may mean an empty map, an empty JSON
object, an empty record, or a block. Write the intended form explicitly:
`Map([])`, `Json::empty_object()`, `Record::{}`, or `{ () }`, respectively.
For example, you can use `1` to represent `UInt32` or `Double` depending on the expected type. If the expected type is not known, the literal will be interpreted as `Int32` by default.

```moonbit
fn expect_double(x : Double) -> Unit {

}

test {
  let x = 1 // type of x is Int32
  let y : Double = 1
  expect_double(1)
}
```

The overloaded literals can be composed. If array literal can be overloaded to `Bytes` , and number literal can be overloaded to `Byte` , then you can overload `[1,2,3]` to `Bytes` as well. Here is a table of overloaded literals in MoonBit:

| Overloaded literal                                          | Default type   | Can be overloaded to                                                                |
|-------------------------------------------------------------|----------------|-------------------------------------------------------------------------------------|
| `10`, `0xFF`, `0o377`, `10_000`                             | `Int32`        | `UInt32`, `Int64`, `UInt64`, `Int16`, `UInt16`, `Byte`, `Double`, `Float`, `BigInt` |
| `"str"`                                                     | `String`       | —                                                                                   |
| `'c'`                                                       | `Char`         | `Int32`                                                                             |
| `3.14`                                                      | `Double`       | `Float`                                                                             |
| `[a, b, c]` (where the types of literals a, b, and c are E) | `Array[E]`     | `FixedArray[E]`, `String`  (if E is of type Char), `Bytes` (if E is of type Byte)   |

There are also some similar overloading rules in pattern. For more details, see [Pattern Matching]().

#### NOTE
Literal overloading is not the same as value conversion. To convert a variable to a different type, you can use methods prefixed with `to_`, such as `to_int()`, `to_double()`, etc.

### Escape Sequences in Overloaded Literals

Escape sequences can be used in overloaded `"..."` literals and `'...'` literals. The interpretation of escape sequences depends on the types they are overloaded to:

- Simple escape sequences

  Including `\n`, `\r`, `\t`, `\\`, and `\b`. These escape sequences are supported in any `"..."` or `'...'` literals. They are interpreted as their respective `Char` or `Byte` in `String` or `Bytes`.
- Byte escape sequences

  The `\x41` and `\o102` escape sequences represent a Byte. These are supported in literals overloaded to `Bytes` and `Byte`.
- Unicode escape sequences

  The `\u5154` and `\u{1F600}` escape sequences represent a `Char`. These are supported in literals of type `String` and `Char`.

## Functions

Functions take arguments and produce a result. In MoonBit, functions are first-class, which means that functions can be arguments or return values of other functions. MoonBit's naming convention requires that function names should not begin with uppercase letters (A-Z). Compare for constructors in the `enum` section below.

### Top-Level Functions

Functions can be defined as top-level or local. We can use the `fn` keyword to define a top-level function that sums three integers and returns the result, as follows:

```moonbit
fn add3(x : Int32, y : Int32, z : Int32) -> Int32 {
  x + y + z
}
```

Note that the arguments and return value of top-level functions require **explicit** type annotations.

Top-level functions and methods can also be introduced with `declare`.
A declared function has a signature but no body, and a later implementation must match that signature.
This is useful when you want to make an API shape available before placing its implementation.

```moonbit
declare fn declared_add(x : Int32, y : Int32) -> Int32

fn declared_add(x : Int32, y : Int32) -> Int32 {
  x + y
}

struct DeclaredCounter(Int32)

declare fn DeclaredCounter::value(self : Self) -> Int32

fn DeclaredCounter::value(self : Self) -> Int32 {
  self.0
}

test "declared functions" {
  @test.assert_eq(declared_add(1, 2), 3)
  @test.assert_eq(DeclaredCounter(4).value(), 4)
}
```

If a declared function has an implementation, the declaration and the implementation must agree on the function name, visibility, type parameters, parameters, return type, and effects.

Top-level values can also be declared with `declare let name : Type`.
Provide the matching `let` definition in the same package:

```moonbit
///|
declare pub let default_limit : Int32

///|
pub let default_limit : Int32 = 100
```

`#alias` belongs on the definition, not on a `declare fn` or `declare let`
declaration.

### Local Functions

Local functions can be named or anonymous. Type annotations can be omitted for local function definitions: they can be automatically inferred in most cases. For example:

```moonbit
fn local_1() -> Int32 {
  fn inc(x) { // named as `inc`
    x + 1
  }
  // anonymous, instantly applied to integer literal 6
  (fn(x) { x + inc(2) })(6)
}

test {
  assert_eq(local_1(), 9)
}
```

For simple anonymous function, MoonBit provides a very concise syntax called arrow function:

```moonbit
  [1, 2, 3].eachi((i, x) => println("\{i} => \{x}"))
  // parenthesis can be omitted when there is only one parameter
  [1, 2, 3].each(x => println(x * x))
```

Although local function supports type inference for types of parameters and return value,
*effect inference* is only supported for the arrow function syntax.
If a `fn` may [raise error](https://docs.moonbitlang.com/en/latest/language/error-handling.html)
or [perform asynchronous operations](https://docs.moonbitlang.com/en/latest/language/async-experimental.html),
it must be explicitly annotated with `raise` or `async`.

Functions, whether named or anonymous, are *lexical closures*: any identifiers without a local binding must refer to bindings from a surrounding lexical scope. For example:

```moonbit
let global_y = 3

fn local_2(x : Int32) -> (Int32, Int32) {
  fn inc() {
    x + 1
  }

  fn four() {
    global_y + 1
  }

  (inc(), four())
}

test {
  @test.assert_eq(local_2(3), (4, 4))
}
```

A local function can only refer to itself and other previously defined local functions.
To define  mutually recursive local functions, use the syntax `letrec f = .. and g = ..` instead:

```moonbit
  fn f(x) {
    // `f` can refer to itself here, but cannot use `g`
    if x > 0 {
      f(x - 1)
    }
  }

  fn g(x) {
    // `g` can refer to `f` and `g` itself
    if x < 0 {
      f(-x)
    } else {
      f(x)
    }
  }
  // mutually recursive local functions
  letrec even = x => x == 0 || odd(x - 1)
  and odd = x => x != 0 && even(x - 1)
```

### Function Applications

A function can be applied to a list of arguments in parentheses:

```moonbit
add3(1, 2, 7)
```

This works whether `add3` is a function defined with a name (as in the previous example), or a variable bound to a function value, as shown below:

```moonbit
test {
  let add3 = fn(x, y, z) { x + y + z }
  assert_eq(add3(1, 2, 7), 10)
}
```

The expression `add3(1, 2, 7)` returns `10`. Any expression that evaluates to a function value is applicable:

```moonbit
test {
  let f = fn(x) { x + 1 }
  let g = fn(x) { x + 2 }
  let w = (if true { f } else { g })(3)
  assert_eq(w, 4)
}
```

### Partial Applications

Partial application is a technique of applying a function to some of its arguments, resulting in a new function that takes the remaining arguments. In MoonBit, partial application is achieved by using the `_` operator in function application:

```moonbit
fn add(x : Int32, y : Int32) -> Int32 {
  x + y
}

test {
  let add10 : (Int32) -> Int32 = x => add(10, x)
  println(add10(5)) // prints 15
  println(add10(10)) // prints 20
}
```

The `_` operator represents the missing argument in parentheses. The partial application allows multiple `_` in the same parentheses.
For example, `Array::fold(_, _, init=5)` is equivalent to `fn(x, y) { Array::fold(x, y, init=5) }`.

The `_` operator can also be used in enum creation, dot style function calls and in the pipelines.

#### WARNING
The syntax `f(a, _, b)` for partial application is deprecated. Use `x => f(a, x, b)` instead.

### Labelled arguments

**Top-level** functions can declare labelled argument with the syntax `label~ : Type`. `label` will also serve as parameter name inside function body:

```moonbit
fn labelled_1(arg1~ : Int32, arg2~ : Int32) -> Int32 {
  arg1 + arg2
}
```

Labelled arguments can be supplied via the syntax `label=arg`. `label=label` can be abbreviated as `label~`:

```moonbit
test {
  let arg1 = 1
  assert_eq(labelled_1(arg2=2, arg1~), 3)
}
```

Labelled function can be supplied in any order. The evaluation order of arguments is the same as the order of parameters in function declaration.

### Optional arguments

An argument can be made optional by supplying a default expression with the syntax `label~ : Type = default_expr`. If this argument is not supplied at the call site, the default expression will be used. For an optional argument without an explicit default, use `label? : Type` (see below).

```moonbit
fn optional(opt~ : Int32 = 42) -> Int32 {
  opt
}

test {
  assert_eq(optional(), 42)
  assert_eq(optional(opt=0), 0)
}
```

The default expression will be evaluated every time it is used. And the side effect in the default expression, if any, will also be triggered. For example:

```moonbit
fn incr(counter~ : Ref[Int32] = { val: 0 }) -> Ref[Int32] {
  counter.val = counter.val + 1
  counter
}

test {
  @test.assert_eq(incr().val, 1)
  @test.assert_eq(incr().val, 1)
  let counter = Ref::{ val: 0 }
  @test.assert_eq(incr(counter~).val, 1)
  @test.assert_eq(incr(counter~).val, 2)
}
```

Optional argument values are regular expressions at the call site. You can pass
expressions that may raise errors or call async functions when in a `raise` or
`async` context:

```moonbit
fn may_fail(x : Int32) -> Int32 raise Failure {
  if x < 0 {
    fail("negative")
  }
  x
}

fn add_with_optional(base : Int32, extra~ : Int32 = 1) -> Int32 {
  base + extra
}

test {
  inspect(add_with_optional(1, extra=may_fail(2)), content="3")
}
```

For async functions, optional argument expressions can call async functions as
usual:

```moonbit

///|
async fn fetch_default() -> Int32 {
  ...
}

///|
async fn build(x~ : Int32 = fetch_default()) -> Int32 {
  ...
}

///|
async fn use_value() -> Int32 {
  build(x=fetch_default())
}
```

If you want to share the result of default expression between different function calls, you can lift the default expression to a toplevel `let` declaration:

```moonbit
let default_counter : Ref[Int32] = { val: 0 }

fn incr_2(counter~ : Ref[Int32] = default_counter) -> Int32 {
  counter.val = counter.val + 1
  counter.val
}

test {
  assert_eq(incr_2(), 1)
  assert_eq(incr_2(), 2)
}
```

The default expression can depend on previous arguments, such as:

```moonbit
fn create_rectangle(a : Int32, b~ : Int32 = a) -> (Int32, Int32) {
  (a, b)
}

test {
  debug_inspect(create_rectangle(10), content="(10, 10)")
}
```

#### Optional arguments without default values

It is quite common to have different semantics when a user does not provide a value.
Optional arguments without default values have type `T?` and `None` as the default value.
When supplying this kind of optional argument directly, MoonBit will automatically wrap the value with `Some`:

```moonbit
fn new_image(width? : Int32, height? : Int32) -> Image {
  if width is Some(w) {
    ...
  }
  ...
}

let img2 : Image = new_image(width=1920, height=1080)
```

Sometimes, it is also useful to pass a value of type `T?` directly,
for example when forwarding optional argument.
MoonBit provides a syntax `label?=value` for this, with `label?` being an abbreviation of `label?=label`:

```moonbit
fn image(width? : Int32, height? : Int32) -> Image {
  ...
}

fn fixed_width_image(height? : Int32) -> Image {
  image(width=1920, height?)
}
```

<a id="autofill-arguments"></a>

### Autofill arguments

MoonBit supports filling specific types of arguments automatically at different call site, such as the source location of a function call.
To declare an autofill argument, simply declare a labelled argument, and add a function attribute `#callsite(autofill(param_a, param_b))`.
Now if the argument is not explicitly supplied, MoonBit will automatically fill it at the call site.

Currently MoonBit supports two types of autofill arguments, `SourceLoc`, which is the source location of the whole function call,
and `ArgsLoc`, which is an array containing the source location of each argument, if any:

```moonbit
#callsite(autofill(loc, args_loc))
fn f(_x : Int32, loc~ : SourceLoc, args_loc~ : ArgsLoc) -> String {
  (
    $|loc of whole function call: \{loc}
    $|loc of arguments: \{args_loc}
  )
  // loc of whole function call: <filename>:7:3-7:10
  // loc of arguments: [Some(<filename>:7:5-7:6), Some(<filename>:7:8-7:9), None, None]
}
```

Autofill arguments are very useful for writing debugging and testing utilities.

### Function alias

MoonBit allows calling functions with alternative names via function alias. Function alias can be declared as follows:

```moonbit
#alias(g)
#alias(h, visibility="pub")
fn k() -> Bool {
  true
}
```

You can also create function alias that has different visibility with the field `visibility`.

## Control Structures

### Conditional Expressions

A conditional expression consists of a condition, a consequent, and an optional `else` clause or `else if` clause.

```moonbit
if x == y {
  expr1
} else if x == z {
  expr2
} else {
  expr3
}
```

The curly brackets around the consequent are required.

Note that a conditional expression always returns a value in MoonBit, and the return values of the consequent and the else clause must be of the same type. Here is an example:

```moonbit
let initial = if size < 1 { 1 } else { size }
```

The `else` clause can only be omitted if the return value has type `Unit`.

### Match Expression

The `match` expression is similar to conditional expression, but it uses [pattern matching]() to decide which consequent to evaluate and extracting variables at the same time.

```moonbit
fn decide_sport(weather : String, humidity : Int32) -> String {
  match weather {
    "sunny" => "tennis"
    "rainy" => if humidity > 80 { "swimming" } else { "football" }
    _ => "unknown"
  }
}

test {
  assert_eq(decide_sport("sunny", 0), "tennis")
}
```

If a possible condition is omitted, the compiler will issue a warning, and the program will terminate if that case were reached.

### Guard Statement

The `guard` statement is used to check a specified invariant.
If the condition of the invariant is satisfied, the program continues executing
the subsequent statements and returns. If the condition is not satisfied (i.e., false),
the code in the `else` block is executed and its evaluation result is returned (the subsequent statements are skipped).

```moonbit
fn guarded_get(array : Array[Int32], index : Int32) -> Int32? {
  guard index >= 0 && index < array.length() else { None }
  Some(array[index])
}

test {
  debug_inspect(guarded_get([1, 2, 3], -1), content="None")
}
```

#### Guard statement and is expression

The `let` statement can be used with [pattern matching](). However, `let` statement can only handle one case. And using [is expression]() with `guard` statement can solve this issue.

In the following example, `getProcessedText` assumes that the input `path` points to resources that are all plain text,
and it uses the `guard` statement to ensure this invariant while extracting the plain text resource.
Compared to using a `match` statement, the subsequent processing of `text` can have one less level of indentation.

```moonbit
enum Resource {
  Folder(Array[String])
  PlainText(String)
  JsonConfig(Json)
}

fn getProcessedText(
  resources : Map[String, Resource],
  path : String,
) -> String raise Error {
  guard resources.get(path) is Some(resource) else { fail("\{path} not found") }
  guard resource is PlainText(text) else { fail("\{path} is not plain text") }
  process(text)
}
```

An ordinary `guard` that may fail must have an `else` clause. If the compiler
cannot prove that a `guard` without `else` always succeeds, it reports
[E0087](https://docs.moonbitlang.com/en/latest/language/error_codes/E0087.html), because failure would implicitly
terminate the program. Use `guard!` when termination is intended. Unlike
`guard`, `guard!` cannot have an `else` clause.

```moonbit
guard! condition  // <=> guard condition else { panic() }
guard! expr is Some(x)
// <=> guard expr is Some(x) else { _ => panic() }
```

When a condition or pattern is exhaustive, use plain `guard` without an `else`.
The compiler reports a warning for a redundant `!` or `else` clause.

```moonbit
fn require_some(value : Int32?) -> Int32 {
  guard! value is Some(result)
  result
}
```

### While loop

In MoonBit, `while` loop can be used to execute a block of code repeatedly as long as a condition is true. The condition is evaluated before executing the block of code. The `while` loop is defined using the `while` keyword, followed by a condition and the loop body. The loop body is a sequence of statements. The loop body is executed as long as the condition is true.

```moonbit
fn main {
  let mut i = 5
  while i > 0 {
    println(i)
    i = i - 1
  }
}
```

```none
5
4
3
2
1
```

The loop body supports `break` and `continue`. Using `break` allows you to exit the current loop, while using `continue` skips the remaining part of the current iteration and proceeds to the next iteration.

```moonbit
fn main {
  let mut i = 5
  while i > 0 {
    i = i - 1
    if i == 4 {
      continue
    }
    if i == 1 {
      break
    }
    println(i)
  }
}
```

```none
3
2
```

The `while` loop also supports an optional `nobreak` clause. When the loop condition becomes false, the `nobreak` clause will be executed, and then the loop will end.

```moonbit
fn main {
  let mut i = 2
  while i > 0 {
    println(i)
    i = i - 1
  } nobreak {
    println(i)
  }
}
```

```none
2
1
0
```

When there is an `nobreak` clause, the `while` loop can also return a value. The return value is the evaluation result of the `nobreak` clause. In this case, if you use `break` to exit the loop, you need to provide a return value after `break`, which should be of the same type as the return value of the `nobreak` clause.

```moonbit
fn main {
  let mut i = 10
  let r = while i > 0 {
    i = i - 1
    if i % 2 == 0 {
      break 5
    }
  } nobreak {
    7
  }
  println(r)
}
```

```none
5
```

```moonbit
fn main {
  let mut i = 10
  let r = while i > 0 {
    i = i - 1
  } nobreak {
    7
  }
  println(r)
}
```

```none
7
```

### For Loop

MoonBit also supports C-style For loops. The keyword `for` is followed by variable initialization clauses, loop conditions, and update clauses separated by semicolons. They do not need to be enclosed in parentheses.
For example, the code below creates a new variable binding `i`, which has a scope throughout the entire loop and is immutable. This makes it easier to write clear code and reason about it:

```moonbit
fn main {
  for i = 0; i < 5; i = i + 1 {
    println(i)
  }
}
```

```none
0
1
2
3
4
```

The variable initialization clause can create multiple bindings:

```moonbit
for i = 0, j = 0; i + j < 100; i = i + 1, j = j + 1 {
  println(i)
}
```

It should be noted that in the update clause, when there are multiple binding variables, the semantics are to update them simultaneously. In other words, in the example above, the update clause does not execute `i = i + 1`, `j = j + 1` sequentially, but rather increments `i` and `j` at the same time. Therefore, when reading the values of the binding variables in the update clause, you will always get the values updated in the previous iteration.

Variable initialization clauses, loop conditions, and update clauses are all optional. For example, the following two are infinite loops:

```moonbit
for i = 1; ; i = i + 1 {
  println(i)
}
for ;; {
  println("loop forever")
}
```

The `for` loop also supports `continue`, `break`, and `nobreak` clauses. Like the `while` loop, the `for` loop can also return a value using the `break` and `nobreak` clauses.

The `continue` statement skips the remaining part of the current iteration of the `for` loop (including the update clause) and proceeds to the next iteration. The `continue` statement can also update the binding variables of the `for` loop, as long as it is followed by expressions that match the number of binding variables, separated by commas.

For example, the following program calculates the sum of even numbers from 1 to 6:

```moonbit
fn main {
  let sum = for i = 1, acc = 0; i <= 6; i = i + 1 {
    if i % 2 == 0 {
      println("even: \{i}")
      continue i + 1, acc + i
    }
  } nobreak {
    acc
  }
  println(sum)
}
```

```none
even: 2
even: 4
even: 6
12
```

### `for .. in` loop

MoonBit supports traversing elements of different data structures and sequences via the `for .. in` loop syntax:

```moonbit
for x in [1, 2, 3] {
  println(x)
}
```

`for .. in` loop is translated to the use of `Iter` in MoonBit's standard library. Any type with a method `.iter() : Iter[T]` can be traversed using `for .. in`.
For more information of the `Iter` type, see [Iterator]() below.

The loop binding may be an exhaustive pattern, so an item can be destructured
directly in the loop header. The pattern must match every possible item; handle
refutable alternatives such as `Some(value)` inside the loop body instead.

```moonbit
test "destructuring patterns in for-in loops" {
  let mut total = 0
  for (x, y) in [(1, 2), (3, 4)] {
    total += x + y
  }
  assert_eq(total, 10)
}
```

`for .. in` loop also supports iterating through a sequence of integers, such as:

```moonbit
test {
  let mut i = 0
  for j in 0..<10 {
    i += j
  }
  assert_eq(i, 45)
  let mut k = 0
  for l in 0..<=10 {
    k += l
  }
  assert_eq(k, 55)
}
```

In addition to sequences of a single value, MoonBit also supports traversing sequences of two values, such as `Map`, via the `Iter2` type in MoonBit's standard library.
Any type with method `.iter2() : Iter2[A, B]` can be traversed using `for .. in` with two loop variables:

```moonbit
for k, v in { "x": 1, "y": 2, "z": 3 } {
  println(k)
  println(v)
}
```

Another example of `for .. in` with two loop variables is traversing an array while keeping track of array index:

```moonbit
fn main {
  for index, elem in [4, 5, 6] {
    let i = index + 1
    println("The \{i}-th element of the array is \{elem}")
  }
}
```

```none
The 1-th element of the array is 4
The 2-th element of the array is 5
The 3-th element of the array is 6
```

Control flow operations such as `return`, `break` and error handling are supported in the body of `for .. in` loop:

```moonbit
fn main {
  let map = { "x": 1, "y": 2, "z": 3, "w": 4 }
  for k, v in map {
    if k == "y" {
      continue
    }
    println("\{k}, \{v}")
    if k == "z" {
      break
    }
  }
}
```

```none
x, 1
z, 3
```

If a loop variable is unused, it can be ignored with `_`.

### Range expression in `for .. in` loop

`for .. in` loops can also be used with range expressions for iterating over a number range:

```moonbit
fn main {
  for x in 0..<5 {
    println(x)
  }
}
```

```none
0
1
2
3
4
```

There are four kinds of range expressions available in `for .. in` loop:

- `a..<b`: iterate from `a` to `b` in increasing order, excluding `b`
- `a..<=b`: iterate from `a` to `b` in increasing order, including `b`
- `a>..b`: iterate from `a` to `b` in decreasing order, excluding `a`
- `a>=..b`: iterate from `a` to `b` in decreasing  order, including `a`

### List comprehension

MoonBit supports list comprehension syntax for constructing a collection by
iterating over another collection or range:

```moonbit
let squares = [ for x in 1..<=5 => x * x ]
let even_numbers = [ for x in 0..<100 if x % 2 == 0 => x ]
let labelled = [ for i, x in ["a", "b", "c"] => "\{i}: \{x}" ]
let map = { 1: 2, 2: 4, 3: 8 }
let present = [ for x in [1, 2, 3] if map.get(x) is Some(y) => y ]
```

The syntax is `[ for ... => ... ]`. The part before `=>` follows the same
iteration rules as `for .. in`: one binder uses `Iter`, two binders use `Iter2`,
and range expressions such as `0..<10` are supported. An optional `if` guard
filters elements before evaluating the result expression. Names introduced by
an `is` expression in the guard, such as `y` above, can be used in the result
expression.

The result defaults to `Array[T]` when there is no expected type. When the
expected type is known, a list comprehension can also construct
`FixedArray[T]`, `ReadOnlyArray[T]`, `String`, `Bytes`, or `Json`:

```moonbit
let text : String = [ for x in 0..<3 => (x + 'a').unsafe_to_char() ]
let bytes : Bytes = [ for x in 0..<3 => x.to_byte() ]
let fixed : FixedArray[_] = [ for x in 1..<=3 => x ]
```

For lazy or infinite sequences, create an `Iter[T]` directly. The following
iterator keeps Fibonacci state in captured variables and is limited before
collection:

```moonbit
let mut p1 = 1
let mut p2 = 0
let fib_numbers : Iter[Int32] = Iter(fn() {
  let next = p1
  p1 = p1 + p2
  p2 = next
  Some(next)
})
let first_six = fib_numbers.take(6).collect()
```

Control flow operations such as `return`, `break`, and `continue` are not
allowed inside list comprehensions.

### Labelled Continue/Break

When a loop is labelled, it can be referenced from a `break` or `continue` from
within a nested loop. For example:

Once a loop has a label, use that label for `break` or `continue` statements
that directly target the loop as well. An unlabelled `break` or `continue`
directly inside a labelled loop is deprecated because it leaves the target
implicit.

```moonbit
test "break label" {
  let mut count = 0
  let xs = [1, 2, 3]
  let ys = [4, 5, 6]
  let res = outer~: for i in xs {
    for j in ys {
      count = count + i
      break outer~ j
    }
  } nobreak {
    -1
  }
  assert_eq(res, 4)
  assert_eq(count, 1)
}

test "continue label" {
  let mut count = 0
  let init = 10
  let res = outer~: for i = init {
    if i == 0 {
      break outer~ 42
    }
    for ;; {
      count = count + 1
      continue outer~ i - 1
    }
  }
  assert_eq(res, 42)
  assert_eq(count, 10)
}
```

### Labelled Blocks

A block can also have a label. `break label~ value` exits the block immediately
and makes `value` the result of the block. This is useful for returning early
from nested control flow without returning from the enclosing function.

```moonbit
fn absolute(n : Int32) -> Int32 {
  result~: {
    if n < 0 {
      break result~ -n
    }
    n
  }
}
```

An unlabelled `break` cannot exit or pass through a labelled block, and
`continue` can only target a labelled loop, not a labelled block.

Block and loop labels share the same namespace. Reusing an enclosing label on
a nested block or loop shadows the outer label and produces
[E0036](https://docs.moonbitlang.com/en/latest/language/error_codes/E0036.html). Use distinct names so that each labelled
`break` or `continue` has an unambiguous target.

### `defer` and `errdefer` expressions

`defer` expression can be used to perform reliable resource cleanup.
The syntax for `defer` is as follows:

```moonbit
defer <expr>
<body>
```

Whenever the program leaves `body`, `expr` will be executed.
For example, the following program:

```moonbit
  defer println("perform resource cleanup")
  println("do things with the resource")
```

will first print `do things with the resource`, and then `perform resource cleanup`.
`defer` expression will always get executed no matter how its body exits.
It can handle [error](https://docs.moonbitlang.com/en/latest/language/error-handling.html),
as well as control flow constructs including `return`, `break` and `continue`.

Consecutive `defer` will be executed in reverse order, for example, the following:

```moonbit
  defer println("first defer")
  defer println("second defer")
  println("do things")
```

will output first `do things`, then `second defer`, and finally `first defer`.

`return`, `break` and `continue` are disallowed in the right-hand side of
`defer`. The cleanup expression may otherwise raise an error and, in async
code, perform async operations. If it raises, its error replaces any error
that caused the body to exit. The following test confirms that the cleanup
error replaces the body error:

```moonbit
  let message = try {
    defer {
      raise Failure("cleanup error")
    }
    raise Failure("body error")
  } catch {
    Failure(message) => message
  }
  assert_eq(message, "cleanup error")
```

`errdefer` has the same general form, but runs its cleanup expression only when
the body raises an error or, for async code, is cancelled:

```moonbit
errdefer <expr>
<body>
```

On normal completion or a `return`, `break`, or `continue`, the cleanup is not
run. Like `defer`, its cleanup expression may raise an error and, in async
code, perform async operations. If it raises, its error becomes the result,
replacing the error that triggered `errdefer`, if any.

It is useful for rolling back partially completed work without handling the
original error:

```moonbit
fn operation_that_may_fail() -> Unit raise {
  fail("operation failed")
}

test "errdefer" {
  let mut cleaned_up = false
  try {
    errdefer {
      cleaned_up = true
    }
    operation_that_may_fail()
  } catch {
    _ => ()
  }
  assert_true(cleaned_up)
}
```

`errdefer` is especially useful for functions that return a resource:

```moonbit
  async fn connect(addr : Addr) -> Tcp {
    let sock = make_tcp_socket()
    errdefer sock.close()
    connect_tcp_socket(sock, addr)
    sock
  }
```

If `connect_tcp_socket` succeeds, `sock` is returned to the caller and must not
be closed. If the connection fails or is cancelled, `sock` is not returned and
must be closed to avoid a resource leak. Hence `errdefer` is used instead of
`defer`.

If the body cannot raise an error, the `errdefer` can never run and produces
[E0091](https://docs.moonbitlang.com/en/latest/language/error_codes/E0091.html). A catch-all handler that only performs cleanup
and re-raises the same error should generally be replaced with `errdefer`; see
[E0092](https://docs.moonbitlang.com/en/latest/language/error_codes/E0092.html).

## Iterator

An iterator is an object that traverse through a sequence while providing access
to its elements. Traditional OO languages like Java's `Iterator<T>` use `next()`
`hasNext()` to step through the iteration process, whereas functional languages
(JavaScript's `forEach`, Lisp's `mapcar`) provides a high-order function which
takes an operation and a sequence then consumes the sequence with that operation
being applied to the sequence. The former is called *external iterator* (visible
to user) and the latter is called *internal iterator* (invisible to user).

The built-in type `Iter[T]` is MoonBit's external iterator implementation. It
exposes `next()` to pull the next value: it returns `Some(value)` and advances
the iterator, or `None` when the iteration is finished.
Almost all built-in sequential data structures have implemented `Iter`:

```moonbit
///|
fn filter_even(l : Array[Int32]) -> Array[Int32] {
  let l_iter : Iter[Int32] = l.iter()
  l_iter.filter(x => (x & 1) == 0).collect()
}

///|
fn fact(n : Int32) -> Int32 {
  let start = 1
  let range : Iter[Int32] = start.until(n)
  range.fold(Int32::mul, init=start)
}
```

Commonly used methods include:

- `each`: Iterates over each element in the iterator, applying some function to each element.
- `fold`: Folds the elements of the iterator using the given function, starting with the given initial value.
- `collect`: Collects the elements of the iterator into an array.
- `filter`: *lazy* Filters the elements of the iterator based on a predicate function.
- `map`: *lazy* Transforms the elements of the iterator using a mapping function.
- `concat`: *lazy* Combines two iterators into one by appending the elements of the second iterator to the first.

Methods like `filter` and `map` are very common on a sequence object e.g. Array.
But what makes `Iter` special is that any method that constructs a new `Iter` is
*lazy* (i.e. iteration doesn't start on call because it's wrapped inside a
function), as a result of no allocation for intermediate value. That's what
makes `Iter` superior for traversing through sequence: no extra cost. MoonBit
encourages user to pass an `Iter` across functions instead of the sequence
object itself.

Pre-defined sequence structures like `Array` and its iterators should be
enough to use. But to take advantages of these methods when used with a custom
sequence with elements of type `S`, we will need to implement `Iter`, namely, a function that returns
an `Iter[S]`. Take `Bytes` as an example:

```moonbit
///|
fn iter(data : Bytes) -> Iter[Byte] {
  let mut index = 0
  Iter(fn() -> Byte? {
    if index < data.length() {
      let byte = data[index]
      index += 1
      Some(byte)
    } else {
      None
    }
  })
}
```

Iterators are single-pass: once you call `next()` or consume them with methods
like `each`, `fold`, or `collect`, their internal state advances and cannot be
reset. If you need to traverse the sequence again, request a new `Iter` from
the source.

Use `[| ... |]` to construct an `Iter` explicitly. Elements, spread syntax,
and comprehensions are supported inside the delimiters:

```moonbit
  let prefix = [| 1, 2, 3 |]
  let values = [| ..prefix, 4, 5 |]
  let squares = [| for x in 1..<=3 => x * x |]
```

In `[| x, y |]`, `x` and `y` are evaluated when the iterator literal is
constructed. For `..xs`, evaluating `xs` happens immediately, while consuming
the resulting iterator remains lazy. A comprehension `[| for ... |]` is fully
lazy and runs as the outer iterator is consumed.

Using an overloaded array literal such as `[x, ..xs]` to construct an `Iter`
from its expected type is deprecated because the type would silently change
evaluation order. Use `[| x, ..xs |]` instead.

## Custom Data Types

There are two ways to create new data types: `struct` and `enum`.

### Struct

In MoonBit, structs are similar to tuples, but their fields are indexed by field
names. A struct can be constructed using a type-qualified struct literal such
as `T::{ field: value }`. The type prefix makes the constructed type explicit,
even when the fields would be sufficient to infer it. A field can be accessed
using the dot syntax `s.f`. If a field is marked as mutable using the keyword
`mut`, it can be assigned a new value.

```moonbit
struct User {
  id : Int32
  name : String
  mut email : String
}
```

```moonbit
fn main {
  let u = User::{ id: 0, name: "John Doe", email: "john@doe.com" }
  u.email = "john@doe.name"
  //! u.id = 10
  println(u.id)
  println(u.name)
  println(u.email)
}
```

```none
0
John Doe
john@doe.name
```

#### Constructing Struct with Shorthand

If you already have some variable like `name` and `email`, it's redundant to repeat those names when constructing a struct. You can use shorthand instead, it behaves exactly the same:

```moonbit
let name = "john"
let email = "john@doe.com"
let u = User::{ id: 0, name, email }
```

An unqualified struct literal can still be inferred when its context identifies
the type. In a direct `let` binding, prefer keeping the type prefix even when no
other struct has the same fields:

```moonbit
let u2 = User::{ id: 0, name, email }
```

#### Struct Update Syntax

It's useful to create a new struct based on an existing one, but with some fields updated.

```moonbit
fn main {
  let user = User::{ id: 0, name: "John Doe", email: "john@doe.com" }
  let updated_user = User::{ ..user, email: "john@doe.name" }
  println(
    (
      $|{ id: \{user.id}, name: \{user.name}, email: \{user.email} }
      $|{ id: \{updated_user.id}, name: \{updated_user.name}, email: \{updated_user.email} }
    ),
  )
}
```

```none
{ id: 0, name: John Doe, email: john@doe.com }
{ id: 0, name: John Doe, email: john@doe.name }
```

#### Custom constructors

MoonBit supports defining a custom constructor for any type. A constructor is a
special method whose name is the same as its result type. The following
examples start with a struct:

```moonbit
#derive(Debug)
struct IntBox {
  value : Int32
}

pub extend IntBox with Debug::{to_repr}
```

The constructor should then be implemented as a method whose name is the same as
the struct type. Its return value must be the struct itself:

```moonbit
fn IntBox::IntBox(value : Int32) -> IntBox {
  { value, }
}
```

If a `struct` declares a constructor, it can be constructed by name directly:

```moonbit
  let box = IntBox(10)
  debug_inspect(box, content="{ value: 10 }")
```

The constructor call follows the constructor method signature, so unlabeled
parameters can be written in the familiar `TypeName(value)` form.

Constructors may also use labeled and optional arguments, just like normal functions:

```moonbit
#derive(Debug)
struct StructWithConstr {
  x : Int32
  y : Int32
}

pub extend StructWithConstr with Debug::{to_repr}
```

```moonbit
fn StructWithConstr::StructWithConstr(x~ : Int32, y~ : Int32 = x) -> StructWithConstr {
  { x, y }
}
```

```moonbit
  let s = StructWithConstr(x=1)
  debug_inspect(s, content="{ x: 1, y: 1 }")
```

Because struct constructors are implemented by normal functions, they may raise errors:

```moonbit
#derive(Debug)
suberror BuildError {
  NegativeInput
}

pub extend BuildError with Debug::{to_repr}

#derive(Debug)
struct Positive {
  value : Int32
}

pub extend Positive with Debug::{to_repr}
```

```moonbit
fn Positive::Positive(x : Int32) -> Positive raise BuildError {
  guard x >= 0 else { raise NegativeInput }
  { value: x }
}
```

```moonbit
  try Positive(10) catch {
    error => debug_inspect(error, content="NegativeInput")
  } noraise {
    value => debug_inspect(value, content="{ value: 10 }")
  }
  try Positive(-1) catch {
    error => debug_inspect(error, content="NegativeInput")
  } noraise {
    value => debug_inspect(value, content="{ value: -1 }")
  }
```

Other types can use the same `fn Type::Type(...) -> Type` form. A custom
constructor cannot have the same name as an existing constructor of that type:

```moonbit
#derive(Debug)
enum Endpoint {
  Host(String, Int32)
}

pub extend Endpoint with Debug::{to_repr}

fn Endpoint::Endpoint(host : String, port~ : Int32 = 80) -> Endpoint {
  Host(host, port)
}

test {
  let endpoint = Endpoint("example.com", port=443)
  debug_inspect(endpoint, content="Host(\"example.com\", 443)")
}
```

Asynchronous constructors are declared with `async fn TypeName::TypeName` and
can be used inside async code:

```moonbit
#derive(Debug)
struct AsyncBox {
  value : Int32
}

///|
pub extend AsyncBox with Debug::{to_repr}
```

```moonbit
async fn AsyncBox::AsyncBox(x : Int32) -> AsyncBox {
  @async.sleep(0)
  { value: x }
}
```

```moonbit
async test "struct constructor async" {
  let box = AsyncBox(10)
  debug_inspect(box, content="{ value: 10 }")
}
```

Creating a value via a custom constructor has exactly the same call semantics as
[enum constructors](),
except that custom constructors cannot be used for pattern matching.
For example, when creating a foreign `struct` using constructors,
the package name can be omitted if the expected type of the expression is known.

Since custom constructors are implemented by normal functions,
they may [raise error](https://docs.moonbitlang.com/en/latest/language/error-handling.html) or [perform asynchronous operations](https://docs.moonbitlang.com/en/latest/language/async-experimental.html).
Custom constructors also support [optional arguments]().
Default values for optional arguments are written on the constructor
implementation, just like normal function signatures.

### Enum

Enum types are similar to algebraic data types in functional languages. Users familiar with C/C++ may prefer calling it tagged union.

An enum can have a set of cases (constructors). Constructor names must start with capitalized letter. You can use these names to construct corresponding cases of an enum, or checking which branch an enum value belongs to in pattern matching:

```moonbit
/// An enum type that represents the ordering relation between two values,
/// with three cases "Smaller", "Greater" and "Equal"
enum Relation {
  Smaller
  Greater
  Equal
}
```

```moonbit
/// compare the ordering relation between two integers
fn compare_int(x : Int32, y : Int32) -> Relation {
  if x < y {
    // when creating an enum, if the target type is known, 
    // you can write the constructor name directly
    Smaller
  } else if x > y {
    // but when the target type is not known,
    // you can always use `TypeName::Constructor` to create an enum unambiguously
    Relation::Greater
  } else {
    Equal
  }
}

/// output a value of type `Relation`
fn print_relation(r : Relation) -> Unit {
  // use pattern matching to decide which case `r` belongs to
  match r {
    // during pattern matching, if the type is known, 
    // writing the name of constructor is sufficient
    Smaller => println("smaller!")
    // but you can use the `TypeName::Constructor` syntax 
    // for pattern matching as well
    Relation::Greater => println("greater!")
    Equal => println("equal!")
  }
}
```

```moonbit
fn main {
  print_relation(compare_int(0, 1))
  print_relation(compare_int(1, 1))
  print_relation(compare_int(2, 1))
}
```

```none
smaller!
equal!
greater!
```

Enum cases can also carry payload data. Here's an example of defining an integer list type using enum:

```moonbit
enum Lst {
  Nil
  // constructor `Cons` carries additional payload: the first element of the list,
  // and the remaining parts of the list
  Cons(Int32, Lst)
}
```

```moonbit
// In addition to binding payload to variables,
// you can also continue matching payload data inside constructors.
// Here's a function that decides if a list contains only one element
fn is_singleton(l : Lst) -> Bool {
  match l {
    // This branch only matches values of shape `Cons(_, Nil)`, 
    // i.e. lists of length 1
    Cons(_, Nil) => true
    // Use `_` to match everything else
    _ => false
  }
}

fn print_list(l : Lst) -> Unit {
  // when pattern-matching an enum with payload,
  // in additional to deciding which case a value belongs to
  // you can extract the payload data inside that case
  match l {
    Nil => println("nil")
    // Here `x` and `xs` are defining new variables 
    // instead of referring to existing variables,
    // if `l` is a `Cons`, then the payload of `Cons` 
    // (the first element and the rest of the list)
    // will be bind to `x` and `xs
    Cons(x, xs) => {
      println("\{x},")
      print_list(xs)
    }
  }
}
```

```moonbit
fn main {
  // when creating values using `Cons`, the payload of by `Cons` must be provided
  let l : Lst = Cons(1, Cons(2, Nil))
  println(is_singleton(l))
  print_list(l)
}
```

```none
false
1,
2,
nil
```

#### Non-exhaustive enums

A library can mark an enum with [`#non_exhaustive`](https://docs.moonbitlang.com/en/latest/language/attributes.html#non-exhaustive-enum-attribute)
when later releases may add constructors. Downstream pattern matches must cover
the currently known constructors and then use `Type::..` to handle constructors
introduced by a future version of the library.

#### Constructor with labelled arguments

Enum constructors can have labelled argument:

```moonbit
enum E {
  // `x` and `y` are labelled argument
  C(x~ : Int32, y~ : Int32)
}
```

```moonbit
// pattern matching constructor with labelled arguments
fn f(e : E) -> Unit {
  match e {
    // `label=pattern`
    C(x=0, y=0) => println("0!")
    // `x~` is an abbreviation for `x=x`
    // Unmatched labelled arguments can be omitted via `..`
    C(x~, ..) => println(x)
  }
}
```

```moonbit
fn main {
  f(C(x=0, y=0))
  let x = 0
  f(C(x~, y=1)) // <=> C(x=x, y=1)
}
```

```none
0!
0
```

It is also possible to access labelled arguments of constructors like accessing struct fields in pattern matching:

```moonbit
enum Object {
  Point(x~ : Double, y~ : Double)
  Circle(x~ : Double, y~ : Double, radius~ : Double)
}

#derive(Debug)
suberror NotImplementedError

pub extend NotImplementedError with Debug::{to_repr}

fn Object::distance_with(
  self : Object,
  other : Object,
) -> Double raise NotImplementedError {
  match (self, other) {
    // For variables defined via `Point(..) as p`,
    // the compiler knows it must be of constructor `Point`,
    // so you can access fields of `Point` directly via `p.x`, `p.y` etc.
    (Point(_) as p1, Point(_) as p2) => {
      let dx = p2.x - p1.x
      let dy = p2.y - p1.y
      (dx * dx + dy * dy).sqrt()
    }
    (Point(_), Circle(_)) | (Circle(_), Point(_)) | (Circle(_), Circle(_)) =>
      raise NotImplementedError
  }
}
```

```moonbit
fn main {
  let p1 : Object = Point(x=0, y=0)
  let p2 : Object = Point(x=3, y=4)
  let c1 : Object = Circle(x=0, y=0, radius=2)
  try {
    println(p1.distance_with(p2))
    println(p1.distance_with(c1))
  } catch {
    _ => println("NotImplementedError")
  }
}
```

```none
5
NotImplementedError
```

#### Constructor with mutable fields

It is also possible to define mutable fields for constructor. This is especially useful for defining imperative data structures:

```moonbit
// A set implemented using mutable binary search tree.
struct Set[X] {
  mut root : Tree[X]
}

fn[X : Compare] Set::insert(self : Set[X], x : X) -> Unit {
  self.root = self.root.insert(x, parent=Nil)
}

// A mutable binary search tree with parent pointer
enum Tree[X] {
  Nil
  // only labelled arguments can be mutable
  Node(
    mut value~ : X,
    mut left~ : Tree[X],
    mut right~ : Tree[X],
    mut parent~ : Tree[X]
  )
}

// In-place insert a new element to a binary search tree.
// Return the new tree root
fn[X : Compare] Tree::insert(
  self : Tree[X],
  x : X,
  parent~ : Tree[X],
) -> Tree[X] {
  match self {
    Nil => Node(value=x, left=Nil, right=Nil, parent~)
    Node(_) as node => {
      let order = x.compare(node.value)
      if order == 0 {
        // mutate the field of a constructor
        node.value = x
      } else if order < 0 {
        // cycle between `node` and `node.left` created here
        node.left = node.left.insert(x, parent=node)
      } else {
        node.right = node.right.insert(x, parent=node)
      }
      // The tree is non-empty, so the new root is just the original tree
      node
    }
  }
}
```

#### Extensible enum

An `extenum` defines an open enum type. Unlike a regular `enum`, an
`extenum` can receive more constructors later, including from another package.
This is useful when a package wants to define the shared event, message, or
extension-point type, while other packages contribute their own cases.

```moonbit
pub extenum LogEvent[T]
```

The declaration defines the type without constructors. Add the initial
constructors with `extenum Type += { ... }`; the visibility on the extension
controls the visibility of those constructors:

```moonbit
pub(all) extenum LogEvent[T] += {
  Info(T)
}
```

The same package can add more constructors later:

```moonbit
pub(all) extenum LogEvent[T] += {
  Warning(T)
  Critical(T, T)
}
```

To extend an extensible enum from another package, the original type declaration
must use `pub`. Qualify the target type with the package that defines it:

```moonbit
pub(all) extenum @base.LogEvent[T] += {
  Debug(T)
}
```

Extensible enum constructors are qualified by the package that defines the
constructor. For constructors from the current package, use the constructor name
directly when the expected type is known. For constructors from another
package, use `@pkg.Constructor` in expressions and patterns. When you want to
make both the extensible enum type and the constructor origin explicit, write
the constructor as `@type_pkg.Type::@constructor_pkg.Constructor`.

When a package imports both the base package and an extension package, values
from both packages have the same extensible enum type:

```moonbit
pub fn describe(event : @base.LogEvent[String]) -> String {
  match event {
    @base.Info(message) => "info: \{message}"
    @base.Warning(message) => "warning: \{message}"
    @base.Critical(code, message) => "critical \{code}: \{message}"
    @plugin.Debug(message) => "debug: \{message}"
    _ => "unknown"
  }
}

pub fn debug_event(message : String) -> @base.LogEvent[String] {
  @plugin.Debug(message)
}

pub fn qualified_debug_event(message : String) -> @base.LogEvent[String] {
  @base.LogEvent::@plugin.Debug(message)
}
```

Pattern matching must include a wildcard branch, because more constructors
can be added outside the current declaration.

Only `extenum` declarations can be extended. Regular `enum` declarations are
closed. Use a regular `enum` when downstream packages should not be able to add
constructors; private or read-only `extenum` declarations are deprecated.

### Tuple Struct

MoonBit supports a special kind of struct called tuple struct:

```moonbit
struct UserId(Int32)

struct UserInfo(UserId, String)
```

Tuple structs are similar to enum with only one constructor (with the same name as the tuple struct itself). So, you can use the constructor to create values, or use pattern matching to extract the underlying representation:

```moonbit
fn main {
  let id : UserId = UserId(1)
  let name : UserInfo = UserInfo(id, "John Doe")
  let UserId(uid) = id // uid : Int32
  let UserInfo(_, uname) = name // uname: String
  println(uid)
  println(uname)
}
```

```none
1
John Doe
```

Besides pattern matching, you can also use index to access the elements similar to tuple:

```moonbit
fn main {
  let id : UserId = UserId(1)
  let info : UserInfo = UserInfo(id, "John Doe")
  let uid : Int32 = id.0
  let uname : String = info.1
  println(uid)
  println(uname)
}
```

```none
1
John Doe
```

### Type alias

MoonBit supports type alias via the syntax `type NewType = OldType`:

```moonbit
pub type Index = Int32
pub type MyIndex = Int32
pub type MyMap = Map[Int32, String]
```

Unlike all other kinds of type declaration above, type alias does not define a new type,
it is merely a type macro that behaves exactly the same as its definition.
So for example one cannot define new methods or implement traits for a type alias.

## Pattern Matching

Pattern matching allows us to match on specific pattern and bind data from data structures.

### Simple Patterns

We can pattern match expressions against

- literals, such as boolean values, numbers, chars, strings, etc
- constants
- structs
- enums
- arrays
- maps
- JSONs

and so on. We can define identifiers to bind the matched values so that they can be used later.

```moonbit
const ONE = 1

fn match_int(x : Int32) -> Unit {
  match x {
    0 => println("zero")
    ONE => println("one")
    value => println(value)
  }
}
```

We can use `_` as wildcards for the values we don't care about, and use `..` to ignore remaining fields of struct or enum, or array (see [array pattern]()).

```moonbit
struct Point3D {
  x : Int32
  y : Int32
  z : Int32
}

fn match_point3D(p : Point3D) -> Unit {
  match p {
    { x: 0, .. } => println("on yz-plane")
    _ => println("not on yz-plane")
  }
}

enum Point[T] {
  Point2D(Int32, Int32, name~ : String, payload~ : T)
}

fn[T] match_point(p : Point[T]) -> Unit {
  match p {
    //! Point2D(0, 0) => println("2D origin")
    Point2D(0, 0, ..) => println("2D origin")
    Point2D(_) => println("2D point")
    _ => panic()
  }
}
```

We can use `as` to give a name to some pattern, and we can use `|` to match several cases at once. A variable name can only be bound once in a single pattern, and the same set of variables should be bound on both sides of `|` patterns.

```moonbit
match expr {
  //! Add(e1, e2) | Lit(e1) => ...
  Lit(n) as a => ...
  Add(e1, e2) | Mul(e1, e2) => ...
  ...
}
```

### NaN in Patterns

A floating-point NaN constant does not match any value, including NaN itself.
Matching against such a constant produces warning [E0095](https://docs.moonbitlang.com/en/latest/language/error_codes/E0095.html)
(`nan_pattern`). Use `is_nan()` in a match guard instead:

```moonbit
///|
pub fn describe(value : Double) -> String {
  match value {
    x if x.is_nan() => "not a number"
    _ => "number"
  }
}

///|
test {
  inspect(describe(0.0 / 0.0), content="not a number")
  inspect(describe(1.0), content="number")
}
```

### Array Pattern

Array patterns can be used to match on the following types to obtain their
corresponding elements or views:

| Type                                  | Element   | View         |
|---------------------------------------|-----------|--------------|
| Array[T], ArrayView[T], FixedArray[T] | T         | ArrayView[T] |
| Bytes, BytesView                      | Byte      | BytesView    |
| String, StringView                    | Char      | StringView   |

Array patterns have the following forms:

- `[]` : matching for empty array
- `[pa, pb, pc]` : matching for array of length three, and bind `pa`, `pb`, `pc`
  to the three elements
- `[pa, ..rest, pb]` : matching for array with at least two elements, and bind
  `pa` to the first element, `pb` to the last element, and `rest` to the
  remaining elements. the binder `rest` can be omitted if the rest of the
  elements are not needed. Arbitrary number of elements are allowed preceding
  and following the `..` part. Because `..` can match uncertain number of
  elements, it can appear at most once in an array pattern.

```moonbit
test {
  let ary = [1, 2, 3, 4]
  if ary is [a, b, .. rest] && a == 1 && b == 2 && rest.length() == 2 {
    inspect("a = \{a}, b = \{b}", content="a = 1, b = 2")
  } else {
    fail("")
  }
  guard ary is [.., a, b] else { fail("") }
  inspect("a = \{a}, b = \{b}", content="a = 3, b = 4")
}
```

Array patterns provide a unicode-safe way to manipulate strings, meaning that it
respects the code unit boundaries. For example, we can check if a string is a
palindrome:

```moonbit
test {
  fn palindrome(s : String) -> Bool {
    for view = s[:] {
      match view {
        [] | [_] => break true
        [a, .. rest, b] => if a == b { continue rest } else { break false }
      }
    }
  }

  inspect(palindrome("abba"), content="true")
  inspect(palindrome("中b中"), content="true")
  inspect(palindrome("文bb中"), content="false")
}
```

When there are consecutive char or byte constants in an array pattern, the
pattern spread `..` operator can be used to combine them to make the code look
cleaner. Note that in this case the `..` followed by string or bytes constant
matches exact number of elements so its usage is not limited to once.

```moonbit
const NO : Bytes = b"no"

test {
  fn match_string(s : String) -> Bool {
    match s {
      [.. "yes", ..] => true // equivalent to ['y', 'e', 's', ..]
    }
  }

  fn match_bytes(b : Bytes) -> Bool {
    match b {
      [.. NO, ..] => false // equivalent to ['n', 'o', ..]
    }
  }
}
```

### Bitstring Pattern

Bitstring patterns can match packed bit fields from byte containers. They are
supported on `BytesView`, `Bytes`, `Array[Byte]`, `FixedArray[Byte]`,
`ReadOnlyArray[Byte]`, and `ArrayView[Byte]`. Use explicit widths with
`be`/`le` suffixes to make endianness clear.
`be` supports widths 1..64; `le` is only defined for byte-aligned widths (8 \*
n), since little-endian order is defined on bytes. Without `..`, the pattern
must consume the entire view.

```moonbit
test {
  let packet : Bytes = b"\xD2\x10\x7F"
  let header : BytesView = packet[0:2]
  let (flag, kind, version, length) = match header {
    [u1be(flag), u3be(kind), u4be(version), u8be(length)] =>
      (flag, kind, version, length)
    _ => fail("bad header")
  }
  assert_eq(flag, 1)
  assert_eq(kind, 0b101)
  assert_eq(version, 0b0010)
  assert_eq(length, 16)
}
```

Use literal bit patterns to validate headers, and `..` to capture the remaining
data for the next parse step.

```moonbit
test {
  let data : Bytes = b"\xF1\xAA\xBB"
  let view : BytesView = data[0:]
  let tag = match view {
    [u4be(0b1111), u4be(tag), .. rest] => {
      assert_eq(rest, b"\xAA\xBB"[0:])
      tag
    }
    _ => fail("bad prefix")
  }
  assert_eq(tag, 0b0001)
}
```

Examples over common byte containers (note the `MutArrayView` slice):

```moonbit
test {
  let b : Bytes = b"\x80"
  guard b is [u1be(1), ..] else { fail("Bytes") }

  let a : Array[Byte] = [b'\x80']
  guard a is [u1be(1), ..] else { fail("Array[Byte]") }

  let f : FixedArray[Byte] = [b'\x80']
  guard f is [u1be(1), ..] else { fail("FixedArray[Byte]") }

  let r : ReadOnlyArray[Byte] = [b'\x80']
  guard r is [u1be(1), ..] else { fail("ReadOnlyArray[Byte]") }

  let v : ArrayView[Byte] = a[:]
  guard v is [u1be(1), ..] else { fail("ArrayView[Byte]") }

  let mv : MutArrayView[Byte] = a.mut_view()
  guard mv[:] is [u1be(1), ..] else { fail("MutArrayView[Byte]") }
}
```

Signed patterns use two's-complement semantics. For example, `u1be` yields `0`
or `1`, while `i1be` yields `0` or `-1`:

```moonbit
test {
  let bytes = b"\x80"
  let u : UInt32 = match bytes[:] {
    [u1be(u), ..] => u
    _ => fail("u1be")
  }
  let i : Int32 = match bytes[:] {
    [i1be(i), ..] => i
    _ => fail("i1be")
  }
  assert_eq(u, 1U)
  assert_eq(i, -1)
}
```

Result types depend on width:

| Width                | Result type        |
|----------------------|--------------------|
| 1..32 bits (`u`/`i`) | `UInt32` / `Int32` |
| 33..64 bits (`u`)    | `UInt64`           |
| 33..64 bits (`i`)    | `Int64`            |

Use `v128le(pattern)` at a byte-aligned offset to extract a 128-bit
little-endian SIMD value. Its payload has type `V128`.

```moonbit
test {
  let bytes = b"\x00\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0A\x0B\x0C\x0D\x0E\x0F"
  let vector : V128 = match bytes {
    [v128le(value)] => value
    _ => fail("expected 16 bytes")
  }
  let _ = vector
}
```

#### NOTE
Known compiler issue: this example is currently skipped for the native Windows
target because the C backend's `v128.load` fallback recurses. This is not an
incompatibility between Windows and SSE2.

### Range Pattern

For builtin integer types and `Char`, MoonBit allows matching whether the value falls in a specific range.

Range patterns have the form `a..<b` or `a..<=b`, where `..<` means the upper bound is exclusive, and `..<=` means the upper bound is inclusive. The older inclusive spelling `a..=b` is accepted and formatted as `a..<=b`.

Descending range patterns `a>..b` and `a>=..b` are also accepted, but produce a warning recommending the equivalent ascending form.

`a` and `b` can be one of:

- literal
- named constant declared with `const`
- `_`, meaning the pattern has no restriction on this side

Here are some examples:

```moonbit
const Zero = 0

fn sign(x : Int32) -> Int32 {
  match x {
    _..<Zero => -1
    Zero => 0
    1..<_ => 1
  }
}

fn classify_char(c : Char) -> String {
  match c {
    'a'..<='z' => "lowercase"
    'A'..<='Z' => "uppercase"
    '0'..<='9' => "digit"
    _ => "other"
  }
}
```

### Map Pattern

MoonBit allows convenient matching on the standard library's `Map` type.
Inside a map pattern, the `key : value` syntax will match if `key` exists in the map, and match the value of `key` with pattern `value`.
The `key? : value` syntax will match no matter `key` exists or not, and `value` will be matched against `map[key]` (an optional).

```moonbit
match map {
  // matches if any only if "b" exists in `map`
  { "b": _, .. } => ...
  // matches if and only if "b" does not exist in `map` and "a" exists in `map`.
  // When matches, bind the value of "a" in `map` to `x`
  { "b"? : None, "a": x, .. } => ...
  // compiler reports missing case: { "b"? : None, "a"? : None }
}
```

- Matching custom types through a `get` method is deprecated. Use `Map` for map patterns instead.
- Currently, the key part of map pattern must be a literal or constant
- Map patterns are always open: the unmatched keys are silently ignored, and `..` needs to be added to identify this nature
- Map pattern will be compiled to efficient code: every key will be fetched at most once

### Json Pattern

When the matched value has type `Json`, literal patterns can be used directly, together with constructors:

```moonbit
match json {
  { "version": "1.0.0", "import": [..] as imports, .. } => ...
  { "version": Number(i, ..), "import": Array(imports), .. } => ...
  ...
}
```

### Default bindings in or-patterns

Every alternative of an or-pattern normally has to bind the same variables.
Use `with` on an alternative to provide defaults for variables that it does not
bind structurally:

```moonbit
fn option_value(value : Int32?) -> Int32 {
  match value {
    Some(x) | (None with x = 0) => x
  }
}

fn pair_value(value : (Int32, Int32)?) -> Int32 {
  match value {
    Some((x, y)) | (None with x = 0, y = 0) => x + y
  }
}

test {
  assert_eq(option_value(None), 0)
  assert_eq(option_value(Some(42)), 42)
  assert_eq(pair_value(None), 0)
  assert_eq(pair_value(Some((20, 22))), 42)
}
```

For multiple defaults, write `(Pattern with x = value, y = value)`. Parentheses
make it clear which alternative receives a default. A default can be a general
expression evaluated in the surrounding scope. It cannot refer to a binder from
the complete pattern, and control flow such as `return`, `break`, `continue`, or
`raise` is not allowed inside the default expression.

### Guard condition

Each case in a pattern matching expression can have a guard condition. A guard
condition is a boolean expression that must be true for the case to be matched.
If the guard condition is false, the case is skipped and the next case is tried.
For example:

```moonbit
fn guard_cond(x : Int32?) -> Int32 {
  fn f(x : Int32) -> Array[Int32] {
    [x, x + 42]
  }

  match x {
    Some(a) if f(a) is [0, b] => a + b
    Some(b) => b
    None => -1
  }
}

test {
  assert_eq(guard_cond(None), -1)
  assert_eq(guard_cond(Some(0)), 42)
  assert_eq(guard_cond(Some(1)), 1)
}
```

Note that the guard conditions will not be considered when checking if all
patterns are covered by the match expression. So you will see a warning of
partial match for the following case:

```moonbit
fn guard_check(x : Int32?) -> Unit {
  match x {
    Some(a) if a >= 0 => ()
    Some(a) if a < 0 => ()
    None => ()
  }
}
```

#### WARNING
It is not encouraged to call a function that mutates a part of the value being
matched inside a guard condition. When such case happens, the part being mutated
will not be re-evaluated in the subsequent patterns. Use it with caution.

## Generics

Generics are supported in top-level function and data type definitions. Type parameters can be introduced within square brackets. We can rewrite the aforementioned data type `List` to add a type parameter `T` to obtain a generic version of lists. We can then define generic functions over lists like `map` and `reduce`.

```moonbit
///|
enum List[T] {
  Nil
  Cons(T, List[T])
}

///|
fn[S, T] List::map(self : List[S], f : (S) -> T) -> List[T] {
  match self {
    Nil => Nil
    Cons(x, xs) => Cons(f(x), xs.map(f))
  }
}

///|
fn[S, T] List::reduce(self : List[S], op : (T, S) -> T, init : T) -> T {
  match self {
    Nil => init
    Cons(x, xs) => xs.reduce(op, op(init, x))
  }
}
```

## Special Syntax

### Pipelines

MoonBit provides convenient pipe syntaxes `x |> f(y)` and `f <| x`, which can be used to chain regular function calls or make nested builder-style code easier to read:

```moonbit
5 |> ignore // <=> ignore(5)
[] |> Array::push(5) // <=> Array::push([], 5)
1
|> add(5) // <=> add(1, 5)
|> x => { x + 1 }
|> ignore // <=> ignore(add(1, 5) + 1)
```

The MoonBit code follows the *data-first* style, meaning the function places its "subject" as the first argument.
Thus, the pipe operator inserts the left-hand side value into the first argument of the right-hand side function call by default.
For example, `x |> f(y)` is equivalent to `f(x, y)`.

You can use the `_` operator to insert `x` into any argument of the function `f`, such as `x |> f(y, _)`, which is equivalent to `f(y, x)`. Labeled arguments are also supported.

The pipe operator can also connect to an arrow function. When piping into an arrow function, the function body must be wrapped in curly braces, for example `value |> x => { x + 1 }`.

The reverse pipe operator applies the right-hand side as the final argument of the left-hand side call. For example, `f <| x` is equivalent to `f(x)`, and `f(a, b) <| c` is equivalent to `f(a, b, c)`. This is especially useful for DSL-like code, since nested calls such as `div([text("hello")])` can instead be written as `div <| [text <| "hello"]`.

```moonbit
let page = div <| [
    text <| "hello",
    section("toolbar") <| fn() { [text <| "save", text <| "cancel"] },
  ]
inspect(
  page,
  content="div(text(hello), toolbar: div(text(save), text(cancel)))",
)
```

Because reverse pipe attaches the final argument, it also works well with functions whose last argument is a lambda, enabling a trailing-lambda style such as `section("toolbar") <| fn () { ... }`.

### Cascade Operator

The cascade operator `..` is used to perform a series of mutable operations on
the same value consecutively. The syntax is as follows:

```moonbit
let arr = []..append([1])
```

Here, `x..f()` is equivalent to `{ x.f(); x }`.

Consider the following scenario: for a `StringBuilder` type that has methods
like `write_string`, `write_char`, `write_object`, etc., we often need to perform
a series of operations on the same `StringBuilder` value:

```moonbit
let builder = StringBuilder()
builder.write_char('a')
builder.write_char('a')
builder.write_object(1001)
builder.write_string("abcdef")
let result = builder.to_string()
```

To avoid repetitive typing of `builder`, its methods are often designed to
return `self` itself, allowing operations to be chained using the `.` operator.
To distinguish between immutable and mutable operations, in MoonBit,
for all methods that return `Unit`, cascade operator can be used for
consecutive operations without the need to modify the return type of the methods.

```moonbit
let result = StringBuilder()
  ..write_char('a')
  ..write_char('a')
  ..write_object(1001)
  ..write_string("abcdef")
  .to_string()
```

### is Expression

The `is` expression tests whether a value conforms to a specific pattern. It
returns a `Bool` value and can be used anywhere a boolean value is expected,
for example:

```moonbit
fn[T] is_none(x : T?) -> Bool {
  x is None
}

fn start_with_lower_letter(s : String) -> Bool {
  s is ['a'..<='z', ..]
}
```

Pattern binders introduced by `is` expressions can be used in the following
contexts:

1. In boolean AND expressions (`&&`):
   binders introduced in the left-hand expression can be used in the right-hand
   expression
   ```moonbit
   fn f(x : Int32?) -> Bool {
     x is Some(v) && v >= 0
   }
   ```
2. In the first branch of `if` expression: if the condition is a sequence of
   boolean expressions `e1 && e2 && ...`, the binders introduced by the `is`
   expression can be used in the branch where the condition evaluates to `true`.
   ```moonbit
   fn g(x : Array[Int32?]) -> Unit {
     if x is [v, .. rest] && v is Some(i) && i is (0..<=10) {
       debug(v)
       println(i)
       debug(rest)
     }
   }
   ```
3. In the following statements after a successful `guard` or `guard!`
   condition:
   ```moonbit
   fn h(x : Int32?) -> Unit {
     guard! x is Some(v)
     println(v)
   }
   ```
4. In the body of a `while` loop:
   ```moonbit
   fn i(x : Int32?) -> Unit {
     let mut m = x
     while m is Some(v) {
       println(v)
       m = None
     }
   }
   ```

Note that `is` expression can only take a simple pattern. If you need to use
`as` to bind the pattern to a variable, you have to add parentheses. For
example:

```moonbit
fn j(x : Int32) -> Int32? {
  Some(x)
}

fn init {
  guard! j(42) is (Some(a) as b)
  println(a)
  debug(b)
}
```

### Regex Literal Expression

`re"..."` is a regex literal expression. Its type is `Regex`.

Regex literals are ordinary expressions, so they can be stored in local
bindings, passed as arguments, used as default argument values, and defined as
constants:

```moonbit
let r : Regex = re"a(b+)"
const IDENT_START : Regex = re"[A-Za-z_]"
const IDENT : Regex = IDENT_START + re"[A-Za-z0-9_]*"
```

Regex values can also be combined with `+` for sequence and `|` for
alternation. In places that require a regex constant expression, such as
[`=~`](), named `const` values defined from regex
literals can be referenced directly.

Unlike ordinary string literals, regex literals do not require double-escaping
backslashes. For example, write `re"/\*"` instead of `re"/\\*"`.

```moonbit
const REGEX_IDENT_START = re"[A-Za-z_]"

const REGEX_IDENT_CONT = re"[A-Za-z0-9_]*"

const REGEX_AB : Regex = re"a" + re"b"

fn regex_default_arg(re~ : Regex = re"abc") -> Bool {
  re.execute("zabc") is Some(_)
}

test {
  let regex : Regex = re"a(b+)"
  assert_true(regex.execute("abbb") is Some(_))
  assert_true(regex.execute("ac") is None)

  assert_true(REGEX_AB.execute("ab") is Some(_))
  assert_true(REGEX_AB.execute("ac") is None)
  assert_true(regex_default_arg())
}
```

Invalid regex literals are rejected at compile time.

Regex literals use MoonBit's regex syntax. The supported forms include:

- Literal characters: ordinary characters match themselves
- Wildcard: `.` matches any single character, including newline
- Character classes: `[abc]`, `[^abc]`, `[a-z]`
- POSIX classes inside character classes: `[[:digit:]]`, `[[:alpha:]]`,
  `[[:space:]]`, `[[:word:]]`, `[[:xdigit:]]`, etc.
- Quantifiers: `*`, `+`, `?`, `{n}`, `{n,}`, `{n,m}`
- Non-greedy quantifiers: `*?`, `+?`, `??`, `{n}?`, `{n,}?`, `{n,m}?`
- Grouping and alternation: `( ... )`, `(?: ... )`, `(?<name> ... )`, `a|b`
- Assertions: `^`, `$`, `\b`, `\B`
- Scoped modifier: `(?i: ... )` for case-insensitive matching

Escape handling is regex-oriented rather than string-oriented. Common escapes
include `\n`, `\r`, `\t`, `\f`, `\v`, escaped metacharacters such as `\.` and
`\(`, and Unicode escapes `\uXXXX` / `\u{X...}`. To match a literal `{`, use
`[{]` rather than `\{`. This leaves room for future interpolation support in
regex literals, where `\{` would conflict with the interpolation syntax.

There are several important semantics and restrictions:

- `^` and `$` are non-multiline anchors: they match only the beginning and end
  of the whole input
- `\b` and `\B` are currently usable when a regex literal is handled as a
  first-class `Regex` value
  They are not currently available in `regex match expression` constant
  contexts such as [`=~`](), but this restriction is
  expected to be relaxed in the future
- POSIX character classes are ASCII-based
- `\d`, `\D`, `\s`, `\S`, `\w`, and `\W` are not supported
  Use `[[:digit:]]`, `[^[:digit:]]`, `[[:space:]]`, `[^[:space:]]`,
  `[[:word:]]`, and `[^[:word:]]` instead
- `\xHH` byte escapes are not supported in `re"..."`; use Unicode escapes or
  ordinary characters instead
- Lookahead, lookbehind, backreferences, and character-class set operations are
  not supported
- In character classes, `-` is used for ranges
  To match a literal dash, escape it as `\-`; putting `-` at the start or end
  of a character class is not supported

Named capture groups such as `(?<id>[0-9]+)` belong to the `Regex` value
itself. They are useful with APIs such as `Regex::execute` and
`MatchResult::named_group`, but they do not introduce MoonBit binders by
themselves.

When a regex literal is used as a first-class `Regex` value, operations such
as `Regex::execute` use first-match semantics: they return the first match
found from the search position. They do not provide a longest-match mode.

### Regex Match Expression

Regex match expressions use the `=~` operator to search a `StringView` with a
regex constant expression. The expression returns `Bool`; use it when a single
boolean check is enough, and use [`lexmatch`]() when several regex
cases return different results.

```moonbit
input =~ re"abc"
input =~ ((PREFIX + SUFFIX) as whole, before=head, after=tail)
input =~ (re"b", before~, after~)
```

The right-hand side must be a regex constant expression: a regex literal such
as `re"abc"`, a named `const`, or an expression built from constants with `+`
(concatenation), `|` (alternation), and parentheses. Arbitrary runtime values
are not allowed.

Use `as` to bind the matched substring. Use `before` and `after` to bind the
unmatched prefix and suffix as `StringView`; `before~` and `after~` are
shorthand forms that bind variables named `before` and `after`.

This is separate from regex named capture groups. For example, in
`re"(?<id>[0-9]+)"`, the name `id` is part of the regex engine's capture
metadata, not a MoonBit binder. If you need a binder in `=~`, use `as`, such
as `(re"(?<id>[0-9]+)" as digits)`.

Like `is`, binders introduced by `=~` can be used in the same boolean-flow
contexts, such as the right-hand side of `&&` and the true branch of `if`.
Regex matching is search-based by default, so `"zabc!" =~ re"abc"` is `true`.
Use anchors such as `^` and `$` when you need to constrain the match to the
beginning or end of the input.

`=~` also uses first-match semantics. It will not support longest-match
behavior.

```moonbit
test {
  let input = " let_name = 42 "
  if (input =~ (
      (REGEX_IDENT_START + REGEX_IDENT_CONT) as ident,
      before=head,
      after=tail
    )) {
    assert_true(head is " ")
    assert_true(ident is "let_name")
    assert_true(tail is " = 42 ")
  } else {
    fail("expected identifier")
  }

  if ("abc" =~ (re"b", before~, after~)) {
    assert_true(before is "a")
    assert_true(after is "c")
  } else {
    fail("expected middle match")
  }

  let source : StringView = "abc"
  if (source =~ (re"." as ch, after=rest)) {
    assert_eq(ch, 'a')
    assert_true(rest is "bc")
  } else {
    fail("expected leading char")
  }

  assert_true("zabc!" =~ re"abc")
  assert_true(!("zabc!" =~ re"^abc"))
}
```

In the example above, `head`, `ident`, `tail`, `before`, `after`, and `rest`
have type `StringView`. The binder `ch` has type `Char`, because `re"."`
matches exactly one character.

### Lexmatch

Use `lexmatch` to match an in-memory `String`, `StringView`, `Bytes`, or `BytesView` against several
regex cases and evaluate the body of the selected case. Its syntax is:

```moonbit
lexmatch input [with first|longest] {
  regex_case => expression
  ...
  [catch_all => fallback_expression]
}
```

Each regex case contains a regex constant expression, optionally with `as`,
`before=`, and `after=` bindings. Use text regexes for text input and byte
regexes for byte input; mixing the two produces [E4234](https://docs.moonbitlang.com/en/latest/language/error_codes/E4234.html).

The strategy controls how overlapping cases are resolved:

- `first` is the default. As with `match`, cases have priority from top to
  bottom, and the first case whose regex can match is selected. This is case
  priority, not a leftmost-first comparison among matches from different
  cases: an earlier unanchored case that matches later in the input takes
  precedence over a later case that matches earlier.
- `longest` selects the case that consumes the longest input prefix. Every
  regex must start with `^`. If several cases consume the same number of
  characters, their source order breaks the tie. Non-greedy quantifiers such
  as `*?` and `+?` are not supported with this strategy.

Use `as` to bind the substring matched by a regex or one of its subexpressions.
Captures have type `StringView`, except that a regex known to match exactly one
character, such as `re"."`, produces a `Char` capture.

`before=` and `after=` bind the unmatched prefix and suffix as `StringView`.
The shorthand forms `before~` and `after~` bind variables with those names,
while `before=_` and `after=_` explicitly discard the corresponding part.
First-match mode supports both bindings. Longest-match mode starts at the
beginning of the input, so it supports `after=` but not `before=`.

For first-match cases, bind or explicitly discard `before` and `after`, or use
`^` and `$` to make the intended boundaries clear. For longest-match cases,
use `after=` when a case consumes only a prefix; add `$` instead when it must
consume the whole input.

```moonbit
test "scan strings" {
  let text = "xx123yy"
  lexmatch text {
    (re"[0-9]+" as digits, before~, after~) => {
      inspect(before, content="xx")
      inspect(digits, content="123")
      inspect(after, content="yy")
    }
    _ => fail("")
  }

  lexmatch "letters123" with longest {
    (re"^[a-z]+" as word, after=rest) => {
      inspect(word, content="letters")
      inspect(rest, content="123")
    }
    _ => fail("")
  }
}
```

A catch-all case is required only when the regex cases do not cover every
possible input. If the compiler can prove that the regex cases are exhaustive,
the catch-all may be omitted. Otherwise it reports [E4224](https://docs.moonbitlang.com/en/latest/language/error_codes/E4224.html).
A present catch-all must be last; a binder such as `rest` receives the entire
input when no regex case matches, while `_` discards it. The compiler reports
[E0090](https://docs.moonbitlang.com/en/latest/language/error_codes/E0090.html) when a regex case or catch-all can never be
selected.

### Byte Regexes

Use `reb"..."` with `=~` or `lexmatch` to match `Bytes` and `BytesView`
without decoding them. A byte regex literal has type `BytesRegex`; like
`Regex`, it can be stored in a constant and combined with `+` or `|`.

Captures matching exactly one byte have type `Byte`. Other captures and the
`before` and `after` bindings have type `BytesView`.

```moonbit
///|
test "byte regex captures" {
  let input : Bytes = b"\xff123!"
  lexmatch input {
    ((reb"^." as first) + (reb"[0-9]+" as digits), after=rest) => {
      let byte : Byte = first
      let number : BytesView = digits
      assert_eq(byte, 0xff)
      assert_eq(number, b"123"[:])
      assert_eq(rest, b"!"[:])
    }
    _ => fail("expected a byte followed by digits")
  }
  assert_true(input =~ reb"^\xff")
}
```

Only ASCII characters may appear directly in byte regex literals. Use `\xHH`
for other bytes, including in character classes and ranges; `\u{...}` is not
supported. `.` and negated classes match any single byte, even above `0x7f`.
Case-insensitive matching, word boundaries, and `[[:word:]]` use ASCII semantics.
Use byte regexes with byte-oriented `lexscan` targets as described below.

### Lexscan

Use `lexscan` to consume successive tokens while it updates the cursor stored
in its target. For text, use `@lexbuf.StringScanner`, `@lexbuf.Lexbuf`, or
`@lexbuf.AsyncLexbuf`; for bytes, use `@lexbuf.BytesScanner`,
`@lexbuf.BytesLexbuf`, or `@lexbuf.AsyncBytesLexbuf`. Custom in-memory scanners
can implement `@lexbuf.Scannable` or `@lexbuf.BytesScannable`.
`lexscan` uses the same case syntax and `first` or
`longest` strategies as `lexmatch`:

```moonbit
lexscan input [with first|longest] {
  regex_case => expression
  ...
  [catch_all => fallback_expression]
}
```

These scanner types require a direct `moonbitlang/core/lexbuf` import. This
runnable example also imports the standard library's `moonbitlang/core/async` runtime so its
asynchronous scanner can be tested with `async test`:

```moonbit
import {
  "moonbitlang/core/async",
  "moonbitlang/core/lexbuf",
}

options("allow-experimental-packages": true)
```

Every `lexscan` regex must start with `^`, because scanning always begins at the
target's current cursor. `lexscan` cases do not support `before=` or `after=`.
They may still use `as` to bind matches, with the same capture types as
`lexmatch`: `StringView` and `Char` for text, or `BytesView` and `Byte` for bytes.

In `first` mode, `lexscan` tests the cases from top to bottom, like `match`, and
selects the first regex that matches at the current cursor. Here `first` refers
to case priority: it does not compare leftmost match positions or match lengths
across cases. Because every `lexscan` regex is anchored with `^`, all cases are
tested from the same current cursor position.

A plain `String`, `StringView`, `Bytes`, or `BytesView` is not a valid `lexscan`
target. Use `lexmatch` to match one in-memory value, or construct a
`StringScanner` or `BytesScanner` when successive scans should share a cursor.

#### String scanners

`@lexbuf.StringScanner` scans an in-memory `StringView`. Subject to the
`lexscan` restrictions above, case selection and captures behave like applying
`lexmatch` to the unconsumed part of `scanner.data`, starting at
`scanner.cursor`. After a regex case is selected, `lexscan` updates
`scanner.cursor` to the end of the match. The same scanner can therefore be
passed to successive calls without slicing the input or updating an offset
manually.

Construct a string scanner with its cursor at `0`:

```moonbit
let scanner = @lexbuf.StringScanner(text)
```

Both the cursor and the `StringView` indexes are measured in UTF-16 code units.
The cursor is relative to `data` and must be in `0..=data.length()`, so `data`
may itself be a slice of a larger string. A catch-all branch must be `_`; it
does not advance the cursor.

The following scanner skips whitespace and returns one token per call. The
test also shows that `lexscan` maintains the cursor:

```moonbit
priv enum Token {
  Word(StringView)
  Integer(StringView)
  Punctuation(Char)
  Eof
}

///|
fn next_string_token(input : @lexbuf.StringScanner) -> Token {
  lexscan input with longest {
    re"^[[:space:]]+" => next_string_token(input)
    re"^[[:alpha:]]+" as word => Word(word)
    re"^[[:digit:]]+" as digits => Integer(digits)
    re"^." as mark => Punctuation(mark)
    _ => Eof
  }
}

///|
test "scan an in-memory string with a maintained cursor" {
  let input = @lexbuf.StringScanner("hello 123!")
  guard next_string_token(input) is Word(word) else { fail("expected word") }
  assert_true(word == "hello")
  assert_eq(input.cursor, 5)
  guard next_string_token(input) is Integer(digits) else {
    fail("expected integer")
  }
  assert_true(digits == "123")
  assert_eq(input.cursor, 9)
  guard next_string_token(input) is Punctuation(mark) else {
    fail("expected punctuation")
  }
  assert_true(mark == '!')
  assert_eq(input.cursor, input.data.length())
  assert_true(next_string_token(input) is Eof)
  assert_eq(input.cursor, input.data.length())
}
```

#### Byte scanners

`@lexbuf.BytesScanner` scans an in-memory `BytesView` using `reb"..."` patterns.
Its cursor is a byte offset relative to its input. A successful case advances
the cursor before its body runs; `_` leaves it unchanged.

```moonbit
///|
test "scan bytes with a maintained cursor" {
  let scanner = @lexbuf.BytesScanner(b"abc\xff")
  lexscan scanner {
    reb"^[a-z]+" as word => {
      assert_true(word == b"abc")
      assert_eq(scanner.cursor, 3)
    }
    _ => fail("expected a word")
  }
  lexscan scanner {
    reb"^." as byte => {
      assert_eq(byte, b'\xff')
      assert_eq(scanner.cursor, 4)
    }
    _ => fail("expected a byte")
  }
  lexscan scanner {
    reb"^." => fail("expected end of input")
    _ => assert_eq(scanner.cursor, 4)
  }
}
```

For streaming byte input, use `@lexbuf.BytesLexbuf` or
`@lexbuf.AsyncBytesLexbuf`, the byte counterparts of the text streaming types
below.

#### Custom scanners

Implement `@lexbuf.Scannable` for a custom in-memory text scanner, or
`@lexbuf.BytesScannable` for a byte scanner. Both traits provide `scan_input`,
`scan_cursor`, and `set_scan_cursor`. The input is a `StringView` or `BytesView`;
the cursor is relative to that view, in UTF-16 code units or bytes respectively.

Keep the input unchanged during a scan. The cursor must be within the input,
and a text cursor must not split a surrogate pair. `lexscan` updates the cursor
before the selected case body runs; a catch-all case leaves its position
unchanged.

```moonbit
///|
priv struct WordScanner {
  input : StringView
  mut cursor : Int32
}

///|
impl @lexbuf.Scannable for WordScanner with fn scan_input(self) {
  self.input
}

///|
impl @lexbuf.Scannable for WordScanner with fn scan_cursor(self) {
  self.cursor
}

///|
impl @lexbuf.Scannable for WordScanner with fn set_scan_cursor(self, cursor) {
  self.cursor = cursor
}

///|
test "scan with a cursor stored in a custom type" {
  let scanner = WordScanner::{ input: "hello!", cursor: 0, }
  lexscan scanner {
    re"^[a-z]+" as word => {
      inspect(word, content="hello")
      assert_eq(scanner.cursor, 5)
    }
    _ => fail("expected a word")
  }
  lexscan scanner {
    re"^[a-z]+" => fail("expected punctuation")
    _ => assert_eq(scanner.cursor, 5)
  }
}
```

The target type must be known at the scan and support exactly one scanning
trait. Generic implementations must cover every instance of the type without
type parameter bounds; alternatively, a non-generic implementation can cover
the exact target type. See [E4235](https://docs.moonbitlang.com/en/latest/language/error_codes/E4235.html),
[E4236](https://docs.moonbitlang.com/en/latest/language/error_codes/E4236.html), and [E4237](https://docs.moonbitlang.com/en/latest/language/error_codes/E4237.html).

#### Streaming scanners

`Lexbuf` and `AsyncLexbuf` retain a cursor between `lexscan` calls. A successful
regex case consumes the matched prefix and commits the cursor to the end of
that match. This makes a recursive or repeated scanner behave like a lexer.
Patterns may span any number of chunks supplied by `from_fn`; a chunk boundary
does not end a token.

As with `lexmatch`, a catch-all is required only when the regex cases are not
exhaustive. A `lexscan` catch-all must be written as `_`: it handles EOF or an
otherwise unmatched character, does not bind the remaining input, and does not
advance the target cursor.

The following scanner skips whitespace and returns one token per call:

```moonbit
priv enum StreamToken {
  StreamWord(StringView)
  StreamInteger(StringView)
  StreamPunctuation(Char)
  StreamEof
}

///|
fn next_token(input : @lexbuf.Lexbuf) -> StreamToken {
  lexscan input with longest {
    re"^[[:space:]]+" => next_token(input)
    re"^[[:alpha:]]+" as word => StreamWord(word)
    re"^[[:digit:]]+" as digits => StreamInteger(digits)
    re"^." as mark => StreamPunctuation(mark)
    _ => StreamEof
  }
}

///|
test "scan a synchronous stream" {
  let chunks = ["hello ", "123!"][:].iter()
  let input = @lexbuf.Lexbuf::from_fn(() => chunks.next())
  guard next_token(input) is StreamWord(word) else { fail("expected word") }
  assert_true(word == "hello")
  guard next_token(input) is StreamInteger(digits) else {
    fail("expected integer")
  }
  assert_true(digits == "123")
  guard next_token(input) is StreamPunctuation(mark) else {
    fail("expected punctuation")
  }
  assert_true(mark == '!')
  assert_true(next_token(input) is StreamEof)
}
```

`AsyncLexbuf` has the same matching and cursor semantics. Its source is an
`async () -> String?` function, so a function that scans it must also be
`async`. MoonBit has no `await` keyword; call the async scanner normally from
async code.

```moonbit
/// Returns the next alphabetic token from an asynchronous lexbuf.
pub async fn next_word(input : @lexbuf.AsyncLexbuf) -> StringView? {
  lexscan input {
    re"^[[:alpha:]]+" as word => Some(word)
    _ => None
  }
}
```

`lexmatch` and `lexscan` case bodies cannot have guards. The expression selects
a case before it evaluates the body, so put any additional condition inside
that body.

### Spread Operator

MoonBit provides a spread operator to expand a sequence of elements when
constructing `Array`, `String`, and `Bytes` using the array literal syntax. To
expand such a sequence, it needs to be prefixed with `..`, and it must have
`iter()` method that yields the corresponding type of element.

For example, we can use the spread operator to construct an array:

```moonbit
test {
  let a1 : Array[Int32] = [1, 2, 3]
  let a2 : FixedArray[Int32] = [4, 5, 6]
  let a3 : @list.List[Int32] = @list.List([7, 8, 9])
  let a : Array[Int32] = [..a1, ..a2, ..a3, 10]
  debug_inspect(a, content="[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]")
}
```

A conditional spread `..if condition { sequence }` contributes the sequence
only when the condition is true:

```moonbit
test {
  let include_middle = true
  let values = [1, ..if include_middle { [2, 3] }, 4]
  assert_eq(values, [1, 2, 3, 4])

  let without_middle = [1, ..if false { [2, 3] }, 4]
  assert_eq(without_middle, [1, 4])
}
```

Similarly, we can use the spread operator to construct a string:

```moonbit
test {
  let s1 : String = "Hello"
  let s2 : StringView = "World"
  let s3 : Array[Char] = [..s1, ' ', ..s2, '!']
  let s : String = [..s1, ' ', ..s2, '!', ..s3]
  inspect(s, content="Hello World!Hello World!")
}
```

The last example shows how the spread operator can be used to construct a bytes
sequence.

```moonbit
test {
  let b1 : Bytes = b"hello"
  let b2 : BytesView = b1[1:4]
  let b : Bytes = [..b1, ..b2, 10]
  inspect(
    b,
    content=(
      #|b"helloell\x0a"
    ),
  )
}
```

### TODO syntax

The `todo` syntax (`...`) is a special construct used to mark sections of code that are not yet implemented or are placeholders for future functionality. For example:

```moonbit
fn todo_in_func() -> Int32 {
  ...
}
```
