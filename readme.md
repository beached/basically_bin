# Basically

# Warning
## Not production ready
The downloads here have no warranty and may not work.  They were built on Ubuntu 26.04

## A new take on BASIC

* Each statement is a single line, unless the line ends in a `\`, with optional whitespace after.  Newlines are also allowed within `(...)`, `[...]` and `{...}`
* Keywords are case insensitive, and are written in lower case, e.g. `function`, `if` and `endif`.  So are the word operators `and`, `or`, `xor`, `not`, `and_nss`, and `or_nss`, and `self`
* Identifiers are case sensitive: `count`, `Count` and `COUNT` are three different names.  This includes the names of types, functions, variables and user defined operators such as `CONCAT`
* Identifiers can have the letters, digits and combining marks of any script, and `_`, but cannot start with a digit or a mark, e.g. `café`, `имя` or `面積`.  This is C++'s rule, Unicode's `XID_Start` and `XID_Continue`
  * Symbols, emoji, spaces and invisible characters, such as a zero width joiner, are errors
  * They must be in normalization form C, so `café` with `e` and a combining accent is an error, rather than another name that looks the same.  Editors normally write that form
  * Different scripts have letters that look the same, such as Latin `a` and Cyrillic `а`.  Those are different names
* Source files are UTF-8, and can start with a byte order mark.  Bytes that are not UTF-8 are an error, and so are the characters that change the direction of text, U+202A to U+202E and U+2066 to U+2069, even in comments and strings, as they can make source look like something it is not.  A string can have one as an escape, e.g. `\u202E`

## Fundamental types:

### Numeric Types
* `Int8` `UInt8`
* `Int16` `UInt16`
* `Int32` `UInt32`
* `Int64` `UInt64`
* `Int128` `UInt128` 
* `Float32` `Float64`

* An integer literal is an `Int64` unless the context gives it another type, e.g. `UInt64(18446744073709551615)`.  A literal that does not fit its type is a compile error.  Decimal literals are limited to 38 digits; use hexadecimal (`&H`) or binary (`&B`) for 39-digit 128-bit values
* A floating point literal is a `Float64` unless the context gives it another type
* All numeric types default to 0 in their representation

#### Conversions
* The only implicit conversions are widening ones that keep the signedness: e.g. `Int8` to `Int32`, `UInt16` to `UInt64`, and `Float32` to `Float64`
* There are no implicit sign changes and no implicit conversions between integers and floating point.  These need `as`
* `as` checks the conversion: a value that does not fit the target type is a precondition violation and terminates the program
* `as` is the only way to request a conversion.  The conversions between numeric types are built in, and a value converts to its own type.  A class declares the others:
  * `operator as Type`, a member of the class, converts `self` to `Type`.  It takes no parameters and cannot change `self`.  A class has at most one for each type
  * A constructor of a class that takes one argument converts that argument to the class.  `98.6 as Celsius` is `Celsius( 98.6 )`
* `x as Type` calls `x`'s `operator as Type`, or else the constructor of `Type` that takes `x`.  When both exist the conversion is declared twice, which is a compile error.  A constructor whose parameter is untyped is used only when no other conversion exists, so a class's own conversion takes the place of a generic one
* A conversion between two types that are not classes of the program, such as a `Boolean` to an `Int64`, is a function
* Conversions are never implicit and never chained: `a as B as C` converts twice, as written
* Like the built in conversions, a conversion only fails when it is given a value it cannot convert, which is a precondition violation.  A conversion that can fail for other reasons, such as parsing a number from a `String`, is a function that throws, e.g. `ParseInt64( s )`

```basic
class Fahrenheit
  var degrees = 0.0
endclass

class Celsius
  private var degrees = 0.0

  function Celsius( d as Float64 )         ' Float64 as Celsius
    degrees = d
  endfunction

  operator as Fahrenheit                   ' Celsius as Fahrenheit
    var f as Fahrenheit
    f.degrees = degrees * 9.0 / 5.0 + 32.0
    return f
  endoperator
endclass

function Main( ) as Int32
  var c = 98.6 as Celsius
  var f = c as Fahrenheit
  std.io.println( f.degrees )              ' 209.48
  return 0
endfunction
```

#### Arithmetic
* When two integers of different sizes are combined, the result has the type of the larger.  Combining signed with unsigned is a compile error
* Integer `/` truncates toward zero and `%` is the remainder.  Division by zero is a precondition violation
* Each integer type has its lowest and highest value as constants, e.g. `Int32.Min` and `UInt8.Max`.  They also work on what stands for a type, such as `T.Max` in a generic function
* What integer `+`, `-`, `*`, `/`, `%` and negation do when the result does not fit depends on how the program is compiled.  It is never undefined, and it is the same for signed and unsigned types and for the lanes of vectors:
  * With `-O0`, the default, it is a precondition violation and stops the program
  * With any other optimization level it wraps, modulo 2<sup>N</sup>: `Int32.Max + Int32.Max` is `-2`, as `UInt32.Max + UInt32.Max` is `4294967294`.  `Int32.Min / -1` is `Int32.Min`, and `Int32.Min % -1` is 0
  * `-ftrapv` always stops the program, and `-fwrapv`, or `-fno-trapv`, always wraps.  When several are given, the last one counts
  * Negating an unsigned number always wraps
  * A constant worked out while compiling cannot overflow: it is a compile error, however the program is compiled
* The integers' member functions say what they do instead, and do the same however the program is compiled.  These are the ones of `add`, and the table after the example has the other operations:

| Function | When the result does not fit |
|----------|------------------------------|
| `n.add_checked( m )` | A precondition violation |
| `n.add_wrapped( m )` | The result modulo 2<sup>N</sup> |
| `n.add_saturated( m )` | The nearest value of the type, its `Min` or `Max` |
| `n.add_overflowing( m )` | A `std.Overflowing( of T )`, whose `value` is the wrapped result and whose `overflowed` is whether it did not fit |
| `n.try_add( m )` | An [`Optional`](#optional-values) with nothing |

```basic
function Main( ) as Int32
	var n = Int32.Max
	std.io.println( n.add_wrapped( 1 ) )             ' -2147483648
	std.io.println( n.add_saturated( 1 ) )           ' 2147483647
	std.io.println( n.try_add( 1 ).has_value( ) )    ' false
	return 0
endfunction
```

| Operation | Forms | |
|-----------|-------|-|
| `add`, `sub`, `mul`, `div`, `rem` | All five | The operators `+`, `-`, `*`, `/` and `%` |
| `negate` | All five | Signed integers only |
| `abs` | All five, and `n.abs( )` | Signed integers only |
| `div_euclid`, `rem_euclid` | All five, and `n.div_euclid( m )` | Euclidean division: the remainder is never negative.  `( -7 ).div_euclid( 2 )` is -4 and `( -7 ).rem_euclid( 2 )` is 1, where `-7 / 2` is -3 and `-7 % 2` is -1 |
| `pow` | All five, and `n.pow( e )` | `e` is any integer.  A negative one is a precondition violation, or nothing from `try_pow` |
| `shl`, `shr` | `_checked`, `_wrapped`, `_overflowing` and `try_` | Shifts by any integer.  What must fit is the count, which is from 0 to less than the width; the wrapped value takes it modulo the width.  Bits shifted out are discarded |

* A form without an ending, such as `n.pow( e )`, does what the operators do when the result does not fit
* A number that does not fit is a bug where it always should, so it is a precondition violation and not an error that is thrown.  Where it might not, such as with numbers from input, use a `try_` form, and `value_or_throw` to throw an error: `price.try_mul( count ).value_or_throw( ErrorType( "The order is too large" ) )`
* Dividing by zero is a precondition violation in all of them, except that the `try_` ones give nothing
* [Vectors](#vectors) of integers have them too, except the `_overflowing` and `try_` forms, and work lane by lane
* `add_overflows( a, b )`, `sub_overflows`, `mul_overflows` and `div_overflows` only ask whether an operation would overflow

The other member functions of integers.  Those about bits use two's complement, and counts are `Int64`:

| Function | Result |
|----------|--------|
| `n.count_ones( )`, `n.count_zeros( )` | How many bits are 1 or 0 |
| `n.count_leading_ones( )`, `n.count_leading_zeros( )` | How many are from the highest bit down |
| `n.count_trailing_ones( )`, `n.count_trailing_zeros( )` | How many are from the lowest bit up |
| `n.rotate_left( count )`, `n.rotate_right( count )` | The bits moved around by any integer, modulo the width |
| `n.reverse_bits( )`, `n.swap_bytes( )` | The bits, or the bytes, in the opposite order |
| `n.ilog2( )` | The logarithm of base 2, rounded down.  A number that is not more than 0 is a precondition violation, or nothing from `n.try_ilog2( )` |
| `n.abs_diff( m )` | The distance between two numbers, as the unsigned type of the same size, so it always fits |
| `n.unsigned_abs( )` | Signed only.  The magnitude as the unsigned type, so it always fits |
| `n.signum( )`, `n.is_positive( )`, `n.is_negative( )` | Signed only.  `signum` is -1, 0 or 1 |
| `n.as_unsigned( )` | Signed only.  The same bits as the unsigned type of the same size.  `n.as_exact_unsigned( )` is a precondition violation when `n` is negative, and `n.try_as_unsigned( )` gives nothing |
| `n.as_signed( )` | Unsigned only.  The same the other way, with `n.as_exact_signed( )` and `n.try_as_signed( )` for when the number is more than the signed type's `Max` |
| `n.is_power_of_two( )` | Unsigned only |
| `n.next_power_of_two( )` | Unsigned only.  The smallest power of 2 that is not less, which is 1 for a 0.  One that does not fit does what the operators do, and wraps to 0.  `n.try_next_power_of_two( )` gives nothing |

The integer types have functions too, which make one of any other integer, or of bytes.  They also work on an alias, and on `T` in a generic function:

| Function | When the number does not fit |
|----------|------------------------------|
| `Int8.from_checked( n )` | A precondition violation, like `n as Int8` |
| `Int8.from_wrapped( n )` | Keeps the lowest bits: `Int8.from_wrapped( 200 )` is -56 |
| `Int8.from_saturated( n )` | The nearest, `Int8.Min` or `Int8.Max` |
| `Int8.from_overflowing( n )` | A `std.Overflowing( of Int8 )` |
| `Int8.try_from( n )` | An `Optional` with nothing |
| `Int32.from_bytes_le( bytes, start )`, `Int32.from_bytes_be( bytes, start )` | The integer in a `Byte[]` from `bytes[start]`, lowest or highest byte first.  `start` is 0 when it is left out.  Too few bytes are a precondition violation |

##### Algebraic floating point operations
`Float32`, `Float64` and vectors of them have the operators `alg_add` `alg_sub` `alg_mul` `alg_div`, which have the precedence of `+` `-` `*` `/`.  `a alg_add b` is the same as `a.algebraic_add( b )`, and the others are `algebraic_subtract`, `algebraic_multiply` and `algebraic_divide`.  They are `+`, `-`, `*` and `/`, except that the compiler may treat them as it would in algebra: regroup them, such as adding a loop's values a vector at a time, and fuse a multiply with an add into one instruction.  `algebraic_divide` may also multiply by `1 / b`.  The result is rounded differently depending on what the compiler does, so it can differ between CPUs and optimization levels.  The operators are never changed this way, and `std.math.multiply_add` always fuses

```basic
total = total alg_add x alg_mul y
```

### Other Types
* `Boolean`
  * Has values `true` or `false` and defaults to `false`
  * Only a `Boolean` can be used as a condition, e.g. in `if` or `while`
* `String`
  * Has a default value of `""` or empty
  * Strings are text, not bytes.  They are Unicode and stored as UTF-8
  * There is a single string type.  A read-only `String` parameter already acts as a view, and substrings passed to read-only parameters behave as if copied, so the compiler may pass a view instead
  * The elements of a `String` are `Char`s, user-perceived characters.  `s[i]` is the `i`th `Char` and `s.size()` is the number of `Char`s, e.g. `"é"` has a `size()` of 1 whether it is stored as one code point or as `e` followed by a combining accent
  * `s.code_points()` and `s.code_units()` give the string's code points and its UTF-8 code units, as `CodePoint[]` and `Char8[]`
  * `s.read( work )` calls `work` with the code units as a read-only `Char8[]` without copying them, which is quicker than `s.code_units()`, e.g. `text.read( function( units ) std.io.println( units.size( ) ) )`.  `work` cannot change `s`
  * Equality compares text: canonically equivalent strings are equal, such as the two forms of `"é"` above.  Ordering compares the strings' normalized code points and is not locale aware
  * A `String` remembers whether it is already normalized, as most text is, so only the first comparison of each has to find out.  After that their code units are compared directly.  Changing the string makes it forget
  * Character boundaries and equivalence follow the Unicode version the compiler was built with
  * `s[i]` and `size()` do not rescan the string each time.  A string records when it is all ASCII without `"\r\n"`, in which case each unit is a `Char`; otherwise the first use of `size()` or `s[i]` goes through it once, and caches its `Char` count and the offset of every 64th `Char`.  It also remembers where the last `Char` used ends, so using them in order does not search for them.  Changing a string discards these.  `foreach c in s` takes constant time per `Char`
  * `s[i] = c` replaces a `Char`, `s.append( x )` adds a `String` or a `Char`, and `+` joins a `String` with either
  * Foreign strings are converted to and from `String` at the FFI boundary (see [Strings](#strings))
  * `String` is a class in the prelude, written with a [union](#unions) and [raw memory](#raw-memory-and-views), though the compiler knows its layout, as it makes the `String`s of literals.  It is 32 bytes, and text of up to 22 code units is kept inside it, without using the heap.  That is enough for any integer.  Longer text is on the heap.  `code_units()` gives a copy
  * `String( units as Char8[] )` makes a string from UTF-8 units.  Units that are not valid UTF-8 are a precondition violation
  * Numbers and `Boolean`s convert to `String` with `as`, e.g. `5 as String`:
    * Integers are written in decimal, e.g. `-42`, up to `Int128` and `UInt128`
    * Floats are written as the shortest text that reads back as the same value, e.g. `0.1`, `1e+16` or `0.30000000000000004`.  A whole number keeps `.0`, e.g. `2.0`, so it still reads as a float.  The others are `inf`, `-inf` and `nan`.  The locale is never used
    * `Boolean`s are `true` and `false`
    * A `Char8` or `Byte` does not convert, as it is neither a number nor text
  * `text as Byte[]` gives the bytes of its UTF-8, and `String( bytes )` or `bytes as String` makes a string from them.  Bytes that are not valid UTF-8 are a precondition violation
  * Input, such as from a file or the network, is `Byte[]`, and might not be valid UTF-8.  `std.try_decode_utf8( bytes )` gives an `Optional( of String )`, which is empty when it is not.  To throw instead, use `std.try_decode_utf8( bytes ).value_or_throw( ErrorType( "Not UTF-8" ) )`
  * The units of a string literal that does not fit inside a `String` are in read-only data, which it borrows: copying it copies no units, and the first change copies them to the heap
  * The whole `String` of a literal is a constant.  One that is all ASCII is used in place when it is only read, so passing it to a function builds nothing at run time.  Others are copied first, without their units, as a `String` remembers where its `Char`s are
  * The Unicode rules, for graphemes, normalization and UTF-8, come from [utf8proc](https://github.com/JuliaStrings/utf8proc), which compiled programs that use them are linked with
* `Char` A user-perceived character, a Unicode extended grapheme cluster, the element type of `String`.  It can hold more than one code point.  It is a class in the prelude.  It is made from a `String` or a `CodePoint`, converts to a `String` with `as`, compares like a `String`, and has `code_points()` and `code_units()`
* `CodePoint` A Unicode scalar value, the element type of `s.code_points()`
* `Char8` A UTF-8 code unit, the element type of `s.code_units()`.  A code unit is part of the encoding of a character, not a character
* `Char8` and `CodePoint` are text, not numbers.  They compare with their own type, `=`, `<>`, `<`, `<=`, `>` and `>=`, in code unit or code point order, and have no arithmetic.  `as` converts them to and from integers, checked like the numeric conversions; a `CodePoint` must also be a Unicode scalar value, at most `&H10FFFF` and not a surrogate
* `Byte` an 8bit type that has no operations other than can be converted to other 8bit types, such as `Int8`/`UInt8`/`Char8`.  It is data that is not known to be text

### Values as Bits
`std.bit_cast( T, value )` is the `T` that has the same bits as `value`:
```basic
class Point
	var x = 0.0 as Float32
	var y = 0.0 as Float32
endclass

function Main( ) as Int32
	var bits = std.bit_cast( UInt64, 1.0 )
	std.io.println( "{:x}", bits )                             ' 3ff0000000000000
	std.io.println( std.bit_cast( Float64, bits ) )            ' 1.0
	var point as Point
	point.y = 2.0
	var bytes = Byte[20]
	std.write_as( point, bytes, 4 )
	std.io.println( std.read_as( Point, bytes, 4 ).y )         ' 2.0
	return 0
endfunction
```

| Function | Description |
|----------|-------------|
| `std.bit_cast( T, value )` | The `T` with the bits of `value`.  Types of different sizes are a compile error |
| `std.read_as( T, bytes, start )` | The `T` whose bytes are in a `Byte[]` from `bytes[start]` |
| `std.write_as( value, bytes, start )` | Puts the bytes of `value` in a `Byte[]` from `bytes[start]`, which must exist |
| `n.to_bytes_le( )`, `n.to_bytes_be( )` | The bytes of an integer, lowest or highest first, e.g. a `Byte[const 4]` for an `Int32`.  `Int32.from_bytes_le` and `from_bytes_be` are the opposite |

* They work with types that are only their bits: numbers, `Boolean`, `Byte`, `Char8`, `CodePoint`, enums, numeric vectors (not mask vectors), and fixed arrays and non-empty classes of those.  A class cannot have a `private` member, a destructor or a copy constructor, or be `layout union`
* What refers to memory is more than its bits, such as a `Handle`, a `String` or an array whose size can change, and so is a class that has one.  Using one is a compile error that says why.  `std.bit_cast` never uses a class's `operator as Byte[]`, so for the bytes of a `String` use `text as Byte[]`
* No constructor runs.  Bits that are not a value of a type, such as a `Boolean` that is 2, a number that an enum does not list, or a surrogate `CodePoint`, are a precondition violation, as are bytes outside the array
* The bytes are as they are in memory, so they depend on the target's byte order.  For a file or the network use `to_bytes_le` and the like.  `start` is 0 when it is left out, and need not be aligned
* The compiler chooses the order of a class's members, unless it is `layout c`.  Padding between them is written as 0

### Vectors
SIMD vectors are built in: several lanes of one number type, worked on together.  The compiler turns them into the target's vector instructions, such as SSE, AVX and AVX-512 or NEON, and splits a vector wider than the CPU's registers into smaller ones, so every vector type works on every target.  As `-march=native` is the default, a program uses the widest instructions of the machine it is built on

* The vector types are in `std.simd`: a vector type is its lanes' type and their number, e.g. `std.simd.Float32x4`, `std.simd.Float64x2`, `std.simd.Int32x8` or `std.simd.UInt8x16`.  Below they are written as after `alias simd = std.simd`, e.g. `simd.Float32x4`, and `alias Float32x4 = std.simd.Float32x4` names one without its namespace.  The lanes are any number type up to 64 bits, their number is a power of two from 2, and a vector is at most 512 bits
* A mask, the result of comparing vectors, has `Boolean` lanes, e.g. `simd.Booleanx4`
* Vectors are values, like numbers: they are copied, have no lifetime of their own, and can be members, array elements and `mutable` parameters.  `var v as simd.Float32x4` is all zeros
* `simd.Float32x4( 1.0, 2.0, 3.0, 4.0 )` gives each lane, and `simd.Float32x4( 0.5 )` gives every lane the same value
* `simd.Float32x4( values, index )` loads `values[index]` to `values[index + 3]` from a `Float32[]` or a one-dimensional fixed array such as `Float32[const 8]`.  A vector of `UInt8` lanes also loads from a `Char8[]` or `Byte[]`.  `std.simd.store( v, values, index )` writes the lanes back to an array of the vector's lane type (not `Char8[]` or `Byte[]`).  The whole range is checked once: an element that does not exist is a precondition violation
* `v[lane]` reads a lane and `v[lane] = x` writes one.  A lane that does not exist is a compile error when the lane is a constant, and a precondition violation otherwise.  A mask's lanes can only be read
* Operators work lane by lane: `+`, `-`, `*`, `/`, `%`, negation, comparisons, which give a mask, and for integer lanes `&`, `|`, `^`, `!`, `<<` and `>>`.  They follow the rules for numbers: what does not fit in an integer lane stops the program or wraps (see [Arithmetic](#arithmetic)), and a division by zero or a shift that is too large in any lane is a precondition violation
* A number combines with every lane, e.g. `v * 2.0`, when its type widens to the lanes' type.  Vectors combine only with their own type: `simd.Float32x4 + simd.Float64x4` is an error, and `as simd.Float64x4` converts
* Vectors of integers have the [member functions of integers](#arithmetic), except the `_overflowing` and `try_` forms, e.g. `v.add_saturated( 1 )` or `v.count_ones( )`:
  * Each lane of the result is what the number in it would give.  Counts are in the lanes' own type, and `is_positive`, `is_negative` and `is_power_of_two` give a mask
  * A precondition violation in any lane stops the program
  * The argument is a vector of the same type, or a number for every lane.  The power of `pow` is always one number
  * Vector types have `from_checked`, `from_wrapped` and `from_saturated`, which take a vector of integers with as many lanes, e.g. `simd.Int8x4.from_saturated( v )`
* Masks combine lane by lane with `and`, `or`, `xor` and `not`, which always evaluate both operands, and compare with `=` and `<>`.  A mask is not a `Boolean`, so `if a < b then` is an error; `std.simd.any( a < b )` and `std.simd.all( a < b )` test its lanes
* `as` converts each lane between vectors with the same number of lanes, checked like the number conversions, e.g. `simd.Float32x4( 2.5 ) as simd.Int32x4`.  `v as String` gives its lanes in brackets, e.g. `(1.0, 2.0, 3.0, 4.0)`

The functions for them are in two namespaces:

| Function | Description |
|---|---|
| `std.simd.lanes( v )` | The number of lanes, as an `Int64` |
| `std.simd.sum( v )`, `product( v )` | The lanes added or multiplied.  Floating point lanes are combined in whatever order is fastest for the target, so the result can differ slightly between targets; combine lanes yourself for a fixed order |
| `std.simd.smallest( v )`, `largest( v )` | The smallest or largest lane.  For floating point, NaN when any lane is NaN |
| `std.simd.select( mask, a, b )` | Each lane of `a` where the mask is `true`, otherwise of `b`.  With a `Boolean` and two numbers, one of them |
| `std.simd.any( mask )`, `all( mask )` | Whether any lane, or every lane, is `true` |
| `std.simd.bits( mask )` | The lanes of a mask as the bits of a `UInt64`, 1 where one is `true`.  Lane 0 is the lowest bit, so `std.math.count_trailing_zeros` of it is the first `true` lane |
| `std.simd.shuffle( v, lanes... )`, `shuffle( a, b, lanes... )` | A vector of the numbered lanes, which are constants: `a`'s lanes are numbered first, then `b`'s.  There can be more or fewer lanes than `v` has, e.g. `shuffle( v, 3, 2, 1, 0 )` reverses a `simd.Float32x4`, and `shuffle( v, 0, 1 )` is a `simd.Float32x2` of its first half |
| `std.simd.store( v, values mutable, index )` | Writes the lanes to `values[index]` on |
| `std.math.min( a, b )`, `max( a, b )` | The smaller or larger, of numbers or of each lane.  For floating point, NaN when either is NaN, on every target |
| `std.math.abs( x )` | The magnitude, of signed integers and floating point.  The minimum value of an integer type stays itself |
| `std.math.sqrt`, `floor`, `ceil`, `round` | The square root, and rounding to a whole number down, up, or to the nearest with halves away from zero.  Floating point only |
| `std.math.reciprocal_sqrt_estimate( x )` | A fast estimate of `1 / sqrt( x )`, for `Float32` and vectors of it.  On x86-64 and AArch64 it is the CPU's estimate, good to about 8 to 12 bits, so results differ between CPUs; refine it, e.g. with Newton's method.  Elsewhere it is `1 / sqrt( x )` |
| `std.math.gcd( a, b )`, `lcm( a, b )` | The largest number that divides both, and the smallest that both divide.  `Int64`s more than 0 only |
| `std.math.multiply_add( a, b, c )` | `a * b + c`, rounded once |
| `std.math.count_trailing_zeros( bits )`, `count_ones( bits )` | Of a `UInt64`, not a vector: the position of the lowest bit that is 1, which is 64 when there is none, and how many are 1 |

The other `std.math` functions take numbers as well as vectors, e.g. `std.math.sqrt( 2.0 )`.  Their arguments must have the same type, so `std.math.min( x, 3 )` with an `Int32` `x` needs `3 as Int32`.  Passing vectors to C is not implemented yet

```basic
alias simd = std.simd

function Main( ) as Int32
	var prices = { 1.0, 2.5, 4.0, 8.0 } as Float32[]
	var v = simd.Float32x4( prices, 0 )
	var discounted = simd.select( v > 3.0, v * 0.5, v )
	std.io.println( discounted )                          ' (1.0, 2.5, 2.0, 4.0)
	std.io.println( simd.sum( discounted ) )              ' 9.5
	return 0
endfunction
```

### Literals
* Integers can be written in decimal, hexadecimal `&H1F`, or binary `&B1010`.  `_` can be used as a digit separator, e.g. `1_000_000`
* Floating point literals support decimal digits, scientific notation such as `1e+16` or `1.5e-3`, and the special values `inf`, `-inf`, and `nan`
* String literals use C style escapes, e.g. `"Line\n"`: `\a` `\b` `\f` `\n` `\r` `\t` `\v` `\\` `\"` `\'` `\?`, a UTF-8 code unit as `\xHH` or up to three octal digits, and a code point as `\uHHHH` or `\UHHHHHHHH`.  Any other escape, or a literal that is not valid UTF-8, is a compile error
* There are no character literals; use `Char( "a" )` or `CodePoint( "a" )`.  The string must hold exactly one `Char` or code point

### Arrays
* Arrays are contiguous ranges of elements.  Square brackets are used for everything to do with arrays, parentheses are only for calls and construction.
* The type of an array of `Type` is written `Type[]`, e.g. `args as String[]`.  A multidimensional array type is written with commas, e.g. `Int32[,]`
* An array is created with `Type[Count{, Count...}]{(...)}`, where each `Count` is the number of elements in that dimension, e.g. `Int32[3,4]`
  * Each element is default constructed unless constructor arguments are given, in which case every element is constructed with them.  The arguments are evaluated once
  * `Type[0]` is an empty array
* Use `Type[Count] align(128)` to request alignment for the array's element storage. The alignment is a positive constant power of two in bytes and must meet the element type's alignment. The array keeps its usual type, and the alignment applies to the base address. Copies and growth preserve the request, including growth from an empty array.
* An assignment must preserve the destination array's allocation alignment. A mismatch known at compile time is an error. Otherwise it is checked before the buffer is replaced. Swapping two dynamic arrays also requires matching allocation alignment.
* Elements are accessed by index via `array[index{, index...}]`.  Indices start at 0
* Array literals can be specified via braced lists `{...}`
  * The elements must all have the same type after any implicit widening.  Integer literals are `Int64` unless the type is given
  * The type can be specified via `as` with the array type
* `Type[]` is built into the language.  It is the only type that owns memory on the heap; `String` and other types that need variable sized storage are built on arrays
  * Heap memory comes from the C library's `malloc`, `realloc`, `aligned_alloc` and `free`. Arrays that use `aligned_alloc` grow by relocating their elements to a new aligned allocation. Running out of memory is a precondition violation
  * Copying an array copies each element, the same way a class copies each member variable, and runs no user code.  Destroying an array destroys each element, in reverse order, then frees the storage
  * An array literal whose elements are all constants, such as `{ 1, 2, 3 }` or `{ TRUE, FALSE }`, has them in read-only data, as a string literal does
  * An array whose elements are in read-only data, such as the bytes of a string literal, borrows them.  Copying it copies no elements, and the first change copies them to the heap
* The unit after the last one of a `Char8[]` is always 0, so that it can be passed to foreign code as a string.  The 0 is not an element: `size()` does not count it, and it cannot be indexed
* Arrays behave like `std::vector`: their elements are on the heap, or in read-only data for a literal of constants.  A fixed array (see [Fixed Arrays](#fixed-arrays)) keeps its elements in place instead

```basic
var a = Int32[10]              ' 10 elements, each 0
var b = Int32[10](7)           ' 10 elements, each 7
var c = Int32[0]               ' empty array
var d = {1,2,3,4}              ' 4 Int64 elements
var e = {1,2,3,4} as Int32[]   ' 4 Int32 elements
var x = b[3]                   ' 4th element
var m = Float64[3,4]           ' 3x4 elements, each 0.0
m[2,3] = 1.5
b.append( 8 )                  ' b now has 11 elements
a.resize( 20 )                 ' a keeps its 10 elements and gains 10 more
```

#### Promising to write array elements

Use `std.optimization.will_write_promise` when you know which elements will be overwritten before use and the compiler cannot tell. It is available in any function. **The compiler trusts this promise. Reading an unwritten element has undefined behavior and can expose uninitialized memory.** This includes copying the array or passing it to code that reads those elements.

```basic
var foo = Int64[1000]
std.optimization.will_write_promise( foo, 0, 50 )
for i = 0 to 50
	foo[i] = i + 1
next
' foo[0] through foo[49] have been written. foo[50] through foo[999] are zero.
```

* The call must immediately follow `var name = T[count]` for the same one-dimensional array of numbers, Booleans, Bytes or Char8s. Explicit element initializers and classes are excluded.
* The range starts at `first` and excludes `limit`, like `for ... to`. The program checks `0 <= first <= limit <= name.size()`. Elements outside the range keep their default values.
* Use integer literals, names or the array's `size()` for the bounds. Compute more complex bounds before declaring the array. To promise the whole array, use `std.optimization.will_write_promise( foo, 0, foo.size() )`.
* The compiler does not check that the writes happen. Account for short writes, errors and early exits before making a promise. Omit the call to keep normal initialization.

#### Multidimensional Arrays
* `Type[,]` has two dimensions, `Type[,,]` three, and so on.  Its elements are together in memory, with the last index changing fastest, and `a[i, j]` takes one index for each dimension.  Each is checked against the size of its dimension
* A literal has a level of braces for each dimension and needs its type: `{ { 1, 2 }, { 3, 4 } } as Int64[,]`.  Every row has the same number of elements.  Without the type it is an array of arrays
* `resize` takes a count for each dimension.  Elements keep their indices, those outside the new sizes are destroyed, and new ones are default constructed.  It always makes new storage
* `size()` is the number of all elements and `size( dim )` that of one dimension.  `foreach` visits every element, with the last index changing fastest
* A `const` of a literal is a fixed array, such as `Int64[const 2, 2]`.  One worked out by running code cannot be a multidimensional array yet
* A foreign function gets a pointer to the first element, and cannot give a multidimensional array

```basic
function Identity( n as Int64 ) as Float64[,]
	var m = Float64[n, n]
	for i = 0 to m.size( 0 )
		m[i, i] = 1.0
	next
	return m
endfunction
```

#### Arrays of Arrays
* The elements of an array can be arrays: `Int32[][]` is an array of `Int32[]`.  Each row has its own size, unlike in a multidimensional array.  There can be any number of levels
* `a[i]` is a row and `a[i][j]` an element of it.  A row is changed in place, e.g. `a[i][j] = 1` or `a[i].append( 2 )`
* `Int32[][3]` makes 3 empty rows, and `Int32[][3]( row )` makes 3 copies of `row`
* In a literal, an empty row has the type of the others: `{ { 1, 2 }, { }, { 3 } }` is an `Int64[][]`
* Types are read from left to right: `Int32[const 3][]` is an array of fixed arrays, and `Int32[][const 3]` a fixed array of 3 arrays.  A fixed array of fixed arrays is an error, as `Int32[const 3, 4]` is the same

```basic
var rows as Int64[][]
rows.append( { 1, 2 } )
rows.append( { } )
rows[1].append( 3 )
foreach row in rows
	std.io.println( row.size( ) )               ' 2, then 1
next
```

#### Array Methods
* Methods never return references into the array.  Reading `array[i]` gives a copy; elements are changed by assigning to `array[i]`
* Sizes and indices are `Int64`
* An out of range index or dimension, `pop()` on an empty array, or a negative count is a precondition violation and terminates the program.  The wrong number of indices, or of counts to `resize`, is a compile error
* Methods that change the array, when called on a non-`mutable` parameter, change a copy (see [Value and Lifetime Model](#value-and-lifetime-model))

Size and shape, for any array

| Method | Description |
|--------|-------------|
| `size()` | Total number of elements |
| `size( dim )` | Number of elements in dimension `dim`, counted from 0 |
| `rank()` | Number of dimensions |
| `is_empty()` | `true` if there are no elements |

Changing the size

| Method | Description |
|--------|-------------|
| `resize( count {, count...} )` | Takes exactly `rank()` counts.  Elements keep their index positions; new elements are default constructed |
| `clear()` | Removes all elements |
| `append( value )` | 1-D only.  Adds `value` to the end |
| `append_all( values )` | 1-D only.  Adds each element of the array `values` to the end |
| `insert( index, value )` | 1-D only.  Inserts `value` before `index` |
| `remove( index {, count} )` | 1-D only.  Removes `count` elements, default 1, starting at `index` |
| `pop()` | 1-D only.  Removes the last element and returns it |
| `reserve( count )` | 1-D only.  Makes room for `count` elements without changing the size |

Searching, for one dimension.  The element type must support `=`, or be `Byte`

| Method | Description |
|--------|-------------|
| `find( value {, start} )` | The index of the first element equal to `value` at or after `start`, default 0, as an `Optional( of Int64 )`, which is empty when there is none |
| `find( test {, start} )` | The same for the first element that `test( element )` is `true` for |
| `find_any( values {, start} )` | The same for the first element equal to any element of the array `values` |
| `matches_at( index, values )` | `true` if the elements from `index` on are those of the array `values`.  `false` when there are not enough of them |
| `contains( value )`, `contains( test )` | `true` if any element equals `value`, or `test( element )` is `true` for one.  For any number of dimensions |

* `value` is converted to the element type first, if that widens it.  A NaN equals nothing, so it is never found
* With a `test`, the elements do not need an `=`
* On a `Char8[]` or `Byte[]`, `find`, `contains`, `find_any` and `matches_at` can also be given a `String`:
  * `units.find( "\r\n", start )` is where that text next starts, `units.contains( "yes" )` whether it is there, and `units.matches_at( n, "true" )` whether it is at `n`.  The code units are compared
  * `units.find_any( ",\n", start )` is the next unit that is any of those characters.  They must be ASCII, or it is a precondition violation
* Searching `Char8[]`, `Byte[]` and `UInt8[]` uses vector instructions, except with a `test`.  Together with [slices](#slices) that makes parsing fast, without copying:

```basic
function Main( ) as Int32
	var line = "12,345,6".code_units( )
	var start = 0
	var total = 0
	while start <= line.size( )
		var stop = line.find( ",", start ).value_or( line.size( ) )
		var number = 0
		std.numeric.from_chars( line.slice( start, stop - start ), number )
		total = total + number
		start = stop + 1
	wend
	std.io.println( "{}", total )     ' 363
	return 0
endfunction
```

Whole array

| Method | Description |
|--------|-------------|
| `fill( value )` | Sets every element to `value` |
| `slice( start )`, `slice( start, count )` | 1-D only.  The elements from `start` to the end, or `count` of them, as a new array.  They are [only copied when they need to be](#slices) |
| `reverse()` | 1-D only.  Reverses the elements in place |
| `sort()`, `sort( before )` | 1-D only.  Sorts in place.  Elements that are equal stay in the order they were |
| `unstable_sort()`, `unstable_sort( before )` | 1-D only.  The same, but equal elements can change places.  It uses no extra memory |

* `sort()` sorts ascending by the element type's `<`, with every NaN last.  `before( a, b )` gives whether `a` comes before `b`, e.g. `names.sort( function( a, b ) a.size( ) < b.size( ) )`
* Elements are moved, never copied, so those that can only be moved can be sorted.
* When `before` throws, `sort` leaves the array as it was.  `unstable_sort` leaves every element in it, in some order
* When `before` is not an order, such as `a <= b`, the order of the result is unspecified.  Every element is still there once
* They work on fixed arrays too

#### Slices
```basic
function Total( values as Int64[] ) as Int64
	var total = 0
	foreach v in values
		total = total + v
	next
	return total
endfunction

function Main( ) as Int32
	var numbers = { 1, 2, 3, 4, 5 } as Int64[]
	std.io.println( "{}", Total( numbers.slice( 1, 3 ) ) )     ' 9, without a copy
	var kept = numbers.slice( 3 )                              ' A copy: 4, 5
	kept[0] = 40                                               ' numbers is as it was
	return 0
endfunction
```

* A slice behaves as a new array, so it is always safe to use.  The compiler refers to the elements where they are, rather than copying them, when the slice is only read:
  * an argument for a parameter that is not `mutable`, and that the function does not change or keep
  * the group of a `foreach` that does not change the element
  * what `[]`, or a method that does not change the array, is used on, and what `append_all` adds
* It is copied when the array could change, or be moved, while the slice is used: by another argument of the same call, the function called, a lambda, or the body of the `foreach`
* A slice that is kept, such as in a variable, a member or a result, is a copy.  Pass the slice to a function, or keep where it starts and its size, to avoid one
* A slice of a slice works the same way.  Slices of a fixed array are of type `Type[]`
* A `start` or `count` outside the array is a precondition violation.  `start` can be the array's size, for no elements

#### Views
`View( of T )` and `MutableView( of T )` are non-escaping, borrowed views of a contiguous range of elements in a container `T`, without copying:

```basic
function Scale( mv as MutableView( of Int64[] ), factor as Int64 )
	foreach x in mv
		x = x * factor
	next
endfunction

function Main( ) as Int32
	var values = { 1, 2, 3, 4 } as Int64[]
	scope
		var mv = values.mutable_view( 1, 2 )
		Scale( mv, 10 )
	endscope
	std.io.println( "{} {} {} {}", values[0], values[1], values[2], values[3] )     ' 1 20 30 4
	return 0
endfunction
```

* Views work on dynamic arrays (`Int64[]`), fixed arrays (`Int64[const 4]`), multidimensional arrays, `String`, and any class with `size( )` and `operator []` (plus `operator []=` for `MutableView`)
* Created with `x.view( )`, `x.view( start )` or `x.view( start, count )`, and `x.mutable_view( ... )` for a writable view.  For a multidimensional array, leading indices select a row, e.g. `grid.view( row )` or `grid.mutable_view( row )`.  Sub-views can be made from a view with `.view( ... )` (or `.mutable_view( ... )` from a `MutableView`).  Out-of-range bounds are a precondition violation
* Methods: `size( )`, `is_empty( )`, `v[i]` (and `mv[i] = value` for `MutableView`), `front( )`, `back( )`, `pop_front( )`, `pop_back( )`, `remove_prefix( n )`, and `remove_suffix( n )`.  `foreach` iterates over the elements, and can modify them in place on a `MutableView`
* Borrowing and lifetime rules are checked at compile time:
  * While a `View` is active, the underlying container cannot be modified (including in a call that also passes it `mutable`)
  * While a `MutableView` is active, access is exclusive: the container cannot be read, modified, or viewed again until the `MutableView` ends.  Use `scope` ... `endscope` to end a view early
  * A view cannot be made from a temporary value or a `cache var`, cannot outlive the container it refers to, and cannot be returned from a function, thrown, or stored in an array or `std.Box` (including when held by a class or captured by a lambda)

#### Fixed Arrays
* `Type[const size{, size...}]` is an array whose size is part of its type, like C's `int v[4]` or C++'s `std::array`.  Its elements are held in place: in its stack frame, or inside the object that has it.  It has no heap storage
  * Each size is a constant the compiler works out: an integer literal, a `const` (including a class's, and one worked out by running code), or `+`, `-`, `*`, `/` and `%` of them.  It must be at least 1
  * `Int32[const 4]` and `Int32[]` are different types, and so are `Int32[const 4]` and `Int32[const 5]`
* `var a as Int32[const 4]` makes one with each element default constructed, so a class element needs a constructor that takes no arguments.  An array literal with one element for each makes one: `var b = { 1, 2, 3, 4 } as Int32[const 4]`, or a literal where a fixed array is expected, such as a `return` or an argument.  With several sizes, the elements are listed with the last index changing fastest
* `a[i, j]` takes one index for each size.  A constant index out of range is a compile error; one worked out when the program runs is checked then, as for any array
* `foreach` visits every element, with the last index changing fastest
* Copying copies each element, and moving one moves each element.  A class that has a fixed array of itself would contain itself, which is an error
* The methods are those that do not change the size: `size()`, the total number of elements, `size( dim )`, `rank()`, `is_empty()`, `fill( value )`, and for one dimension `reverse()`, `slice( start )`, `slice( start, count )` (which gives a `Type[]`), `find`, `find_any`, `matches_at`, `sort`, `unstable_sort`, and `contains` for any number.  The others are a compile error that suggests `Type[]`
* A fixed array can be given to a read-only `Type[]` parameter, or `Type[,]` when it has two sizes, and so on.  The function sees its elements without a copy, unless it changes its parameter, which then has its own copy.  A `mutable` parameter has to be the fixed array's own type, as a `Type[]` could change size.  `a as Int32[]` copies the elements into an array whose size can change
* A fixed array uses stack space for all of its elements.  One variable or temporary of more than 65536 bytes is a compile error, so that a large array does not crash the program; `--stack-limit=bytes` changes the limit.  A large array belongs in a `Type[]`
* `std.refl.typename` gives `Int32[const 2, 3]`, `std.refl.rank` the number of sizes, and `std.refl.elementtype` the element type
* In a `layout c` class it is a C array, and passed to foreign code it is a pointer to its first element (see [Foreign Function Interface](#foreign-function-interface))

```basic
const width = 3

class Grid
	var cells as Int32[const 2, width]
endclass

function Total( values as Int64[] ) as Int64     ' takes Int64[const n] too
	var sum = 0
	foreach v in values
		sum = sum + v
	next
	return sum
endfunction

function Main( ) as Int32
	var g = Grid( )
	g.cells[1, 2] = 42                      ' two indexes, one for each size
	var squares as Int64[const 4]
	for i = 0 to 4
		squares[i] = i * i
	next
	std.io.println( "{} {}", Total( squares ), g.cells.size( ) )    ' 14 6
	return g.cells[1, 2] as Int32
endfunction
```

## Statements
* A `var`, parameter, `foreach` element or `catch` variable that nothing names gives a warning.  `_` ignores a value:
  * `_ = expression` evaluates the expression and ignores its value.  `_ = a` marks `a` as used, e.g. a variable that is only there for its destructor
  * `_` as a parameter, `foreach` element, `catch` variable or `for` counter declares nothing, so there can be several: `function compare( a as Int64, _ as Int64 )`, `catch( _ as DivideByZero )`.  A `_` parameter is still passed by callers
  * `_` cannot be read, and `var _` is not allowed
* A call whose result is not used gives a warning, for every function and method that returns a value.  Write `_ = f( )` when that is meant
* `var` is used to create a variable
* `let` is reserved.  Using it is an error that suggests `var`
* `var ident = <value|Type(...)>` creates a variable from a value or a constructor call
* `var ident as Type` creates a default constructed variable of `Type`.  It is the same as `var ident = Type()`, so `Type` must have a default constructor
* Assignment, `target = expression`, is a statement.  Inside an expression `=` is always comparison, so `a = b = c` assigns the `Boolean` result of `b = c` to `a`
* `scope` ... `endscope` introduces an explicit nested block.  Variables and [views](#views) declared inside it end at `endscope`, running destructors and releasing borrows before the enclosing block continues

```basic
var x = UInt32(5)
var y = 5
var p = Point(1,2)
var f = Float64()
var g as Float64          ' same as var g = Float64()
var a as Int32[]          ' empty array of Int32
private var n as Int64    ' a private class member
```

### Constants
* `const name = expression` declares a constant.  The expression must be known at compile time: a literal, another constant, or anything the compiler can work out by running it while compiling (see [Compile-Time Evaluation](#compile-time-evaluation))
* Constants can be declared at the top level of a program, in a namespace, in a function, or in a class; they never change, so they are not global variables
* A class's constant is `Class.name`, e.g. `geo.Point.origin_name`.  The class's functions, constants and member variable values use it by its name alone.  A `private const` can only be used by the class's own functions.  It does not belong to each object, so `p.origin_name` is an error
* A constant is a number, a `Boolean`, a `Char8`, a `Byte`, a `CodePoint`, an `enum`, a `String`, an array, or an object of a class.  A `String` constant built from literals, other `String` constants and `+` is worked out without running anything, e.g. `const title = app.name + " 1.0"`
* An array constant, `const primes = { 2, 3, 5, 7 }`, is a fixed array (see [Fixed Arrays](#fixed-arrays)): its size never changes, so it is part of its type, `Int64[const 4]`.  `{...} as Int32[]` or `as Int32[const 4]` gives the element type
  * Its elements are numbers, `Boolean`s, `Char8`s or `Byte`s, as literals or constants.  They are stored once, in read-only data, and reading them, `foreach` and passing them to a read-only parameter copy nothing
  * It cannot be changed: assigning an element, a `foreach` that changes its element, `fill`, `reverse` and passing it as `mutable` are errors.  `var copy = primes` is a fixed array that can be changed, and `primes as Int64[]` an array whose size can change
  * An element at a constant index, and `size()`, are constants, so `if primes[0] = 2 then` is decided when compiling, and `Int32[const primes[2]]` is a fixed array of 5
* `std.target.arch` and `std.target.os` are the target's CPU and operating system, such as `"x86_64"`, `"aarch64"` or `"riscv64"`, and `"linux"`, `"macos"` or `"windows"`.  `std.target.is_debug` is a `Boolean` constant that is `true` when standard library postcondition checks are enabled (`-O0` by default, or `--check-std-post`) and `false` otherwise

### Enums
* `enum Name {as Type}`, then a line for each value, `name {= number}`, and `endenum`.  An `enum` is a type of its own whose only values are the ones it lists
* It is held as an integer, `Type`, of up to 64 bits.  Without a type, it is held as an `Int32`, like an enum in C
* A value without a number is one more than the last, and the first is 0.  A number is an integer constant: literals, `const`s, and arithmetic, binary bitwise operators (`&`, `|`, `^`) and shifts of them (unary `!` is not supported here).  Two values with the same number are a compile error; use a `const` for another name
* A value is always written with the name of its `enum`, such as `TokenKind.comma`.  That is its own name, not that of an `alias`
* Values compare, by number, with others of the same `enum`.  They have no arithmetic
* `as` converts a value to its number, and a number to a value.  A number that is not one of the values is a precondition violation, or a compile error when it is a constant.  So a variable always holds one of the listed values
* `as String` gives a value's name, which is also how it is printed and formatted
* A variable, member or array element made without a value is the first one listed
* A `switch` on an `enum` without a `default` has to have a `case` for every value, or it is a compile error that lists those that are missing.  Adding a value then shows every `switch` to change.  When each `case` returns, nothing is needed after `endswitch`
* A LIB function can take an `enum`, or an array of one, that is not `mutable`, and can return one.  What it returns is checked, as `as` is.  Where C could write any number, in a `mutable` parameter or a `layout c` class, use the integer type and convert it

```basic
enum TokenKind as UInt8
  number
  plus
  comma = 44
endenum

function Describe( kind as TokenKind ) as String
  switch kind
  case TokenKind.number
    return "a number"
  case TokenKind.plus, TokenKind.comma
    return std.format( "the symbol {}", kind )
  endswitch
endfunction
```

### Compile-Time Evaluation
A constant whose value is not a literal is worked out while compiling, by running the code it calls.  Any function can run, recursive or not, with the same rules as when the program runs:
```basic
function Fib( n as Int64 ) as Int64
	if n < 2 then
		return n
	endif
	return Fib( n - 1 ) + Fib( n - 2 )
endfunction

const fib = Fib( 30 )            ' 832040, with no call left when the program runs

class Board
	var cells as Int64[const fib % 7]   ' a fixed array of 6
endclass
```
* A constant can use other constants and call functions, but not variables or parameters
* Its value can be a number, `Boolean`, `Char8`, `Byte`, `CodePoint`, `enum`, `String`, an array of them, or an object of a class made of them, including its `private` members.  A `Handle`, an `Any`, a vector, a lambda, a `layout union` class, and a class with a destructor or copy constructor cannot be a constant
  * An array of numbers, `Boolean`s, `Char8`s or `Byte`s is a fixed array in read-only data, as an array literal constant is.  An array of `String`s or objects is made where it is used
  * An object is made from the values its members had, without running a constructor.  Each use is its own copy
* It works out like a literal: an `if` on it is decided when compiling, and it can be a fixed array's size
* What cannot be done while compiling is a compile error that says what and where: writing to standard output or a file, reading, a `lib` function, a system call, `asm`, and an error nothing catches.  Only the functions of the runtime library that work out values, such as those that format floats, can run
* A precondition violation while compiling is a compile error, with its check and line, e.g. `it reached a precondition violation (index.range) in Pick at line 5`.  So `const bad = 10 / 0` does not compile
* `std.compile_error( message )` makes its message a compile error when it runs while compiling.  When the program runs it is a precondition violation
* Working out one constant can take at most 10 seconds; `--const-eval-limit=seconds` changes that
* How: the program checked so far is compiled for the compiler's own machine, and run with LLVM's JIT in a separate process, so a crash or an endless loop cannot stop the compiler.  Constants that nothing needs while checking are worked out together, at the end of checking, in one run

`name as Type const` is a parameter that is a constant when the caller has one.  A call whose argument for it is a constant, or can be worked out while compiling, calls a version of the function made for that value, where the parameter is a `const`.  Other calls share the function itself.  `std.refl.can_evaluate( name )` tells which version this is, and the branch an `if` on it does not take is not checked:
```basic
function Scale( factor as Int64 const, value as Int64 ) as Int64
	if std.refl.can_evaluate( factor ) then
		const doubled = factor * 2     ' worked out while compiling
		return value * doubled
	endif
	return value * factor * 2
endfunction

function Main( args as String[] ) as Int32
	var n = args.size( )
	std.io.println( Scale( 5, 3 ) )        ' 30, from the version for 5
	std.io.println( Scale( n, 3 ) )        ' the shared version, for a variable n
	return 0
endfunction
```
* `const` parameters must have a type, and cannot be `mutable` or a pack.  Member functions, constructors and `operator ()` can have them too.  Other operators always use the shared version
* `std.refl.evaluate( expression )` works out an expression's value while compiling, where it is used; it is an error when it cannot be.  `std.refl.can_evaluate( expression )` is `TRUE` when it can: it uses no variables, and does nothing that cannot be done while compiling.  A precondition violation or `std.compile_error` in it is still a compile error
* This is how `std.format`, `std.io.print` and `std.io.println`, and a `File`'s `print` and `println`, check a constant format: the prelude parses it while compiling, checks it against the arguments' types, and the program uses the parsed format without parsing it again

#### Type Parameters
`T as Type const` is a parameter that is a type.  The function is made for each type it is called with, and `T` stands for that type in the later parameters, the result and the body, as an `alias` does:
```basic
function Read( T as Type const, text as String ) as T
	var value as T
	if not std.numeric.from_chars( text, value ).ok( ) then
		throw ErrorType( "Not a " + std.refl.typename( T ), 1 )
	endif
	return value
endfunction

function Main( ) as Int32
	var n = Read( Int32, "42" )
	std.io.println( "{} {}", n, std.refl.typename( n ) )     ' 42 Int32
	return 0
endfunction
```
* The argument is any type: `Int32`, `String[]`, `Int32[const 4]`, an `alias` or `std.refl.typeof( x )`.  Unlike other `const` parameters, it is always known when compiling, so there is no shared version
* It must be `const`, and cannot be `mutable`, a pack, or have a default value.  Functions, member functions, constructors, lambdas and `operator ()` can have them; other operators and `declare` cannot
* `Type` cannot be the name of a class
* A function that takes only types and returns a `Boolean` is a predicate, a question about types.  When types alone decide its answer, through `std.refl` queries, `is`, `not`, `and`, `or`, `if` and other predicates, an `if` on a call of it is decided when compiling too, and the branch not taken is not checked.  Otherwise it runs like any other function
```basic
function IsOrdered( T as Type const ) as Boolean
	return std.refl.valid( std.refl.value( T ) < std.refl.value( T ) )
endfunction
```

#### Where
`where condition` at the end of a function's declaration says what has to be true of a call's types for the function to be chosen.  The condition is any `Boolean` that can be worked out while compiling, usually a predicate:
```basic
function IsOrdered( T as Type const ) as Boolean
	return std.refl.valid( std.refl.value( T ) < std.refl.value( T ) )
endfunction

function Largest( T as Type const, a as T, b as T ) as T where IsOrdered( T )
	if a < b then
		return b
	endif
	return a
endfunction

function Describe( value ) as String
	return "something"
endfunction

function Describe( value ) as String where IsOrdered( std.refl.typeof( value ) )
	return "something with an order"
endfunction

function Main( ) as Int32
	std.io.println( Largest( Int64, 3, 7 ) )     ' 7
	std.io.println( Describe( 1.5 ) )            ' something with an order
	std.io.println( Describe( { 1, 2 } ) )       ' something
	return 0
endfunction
```
* A function whose condition is `false` is not one the call can choose.  When no function is left, it is a compile error that says which part of the condition is false, and why when that is a `std.refl.valid`
* When two functions match the arguments equally well, one with a `where` is chosen over one without.  Two with a `where` are ambiguous, however their conditions are related; add `and not` to one of them
* Functions, member functions, constructors and operators can have one.  `Main`, destructors, copy constructors, constructors that take no arguments, `operator as`, `operator []`, `operator []=`, lambdas and `declare` cannot
* The condition can use the parameters only in `std.refl.typeof`, `std.refl.valid` and `is`, as they have no values yet
* It is about the call only.  What the function's body needs beyond it is an error in the body, as in any generic function
* A condition that depends on itself, such as one that asks whether the function can be called with the same types, is a compile error, even in `std.refl.valid`
* A function without type parameters or untyped parameters whose condition is `false`, e.g. `where std.target.os = "linux"` on another system, is not checked
* A signature can need something of a type without a `where`.  When a parameter's type or the result's uses `T.Name`, such as `function Zero( T as Type const ) as T.Element`, the function is only one the call can choose when `T` has a `Name`, an [`alias`](#aliases-in-classes) or a type it was given.  When no function is left, the error says what `T` does not have
  * Only that takes the function out.  Anything else wrong in a signature, such as a misspelled type, is an error, and so is a `T.Name` that only the body uses
  * It does not make the function a better match, as a `where` does.  A function without it matches a `T` that has a `Name` equally well, so one of the two needs a `where`
  * It does not apply to `operator as`, `operator []` and `operator []=`, which cannot have a `where` either
* `where` is only a keyword there, so it can also be a name

#### Generic Classes
`class Name( of T, U )` declares a class for types that are given when it is used.  `T` and `U` are names for them inside the class:
```basic
class Stack( of T )
	private var items as T[]

	function Push( value as T )
		items.append( value )
	endfunction

	function Pop( ) as T
		return items.pop( )
	endfunction
endclass

alias Words = Stack( of String )

function Main( ) as Int32
	var numbers as Stack( of Int64 )
	numbers.Push( 5 )
	var names = Stack( of String )( )
	var words as Words                     ' the same type as names
	std.io.println( numbers.Pop( ) )       ' 5
	return 0
endfunction
```
* `Stack( of Int64 )` is a type like any other: for variables, parameters, arrays, `is` and `std.refl`.  `Stack( of Int64 )( args )` constructs one and `Stack( of Int64 )[3]` makes an array of them.  The types are always written; they are not worked out from the constructor's arguments
* Each set of types makes its own class, with no conversions between them
* Constructors and the destructor use the name alone, `function Stack( )` and `function ~Stack( )`.  Everywhere else in the class its own type needs its types too, e.g. `var children as Node( of T )[]`
* A member function is only checked when it is used, so a class can have ones that only work for some types.  Errors in one say which types the class was made for, and where that was first used.  A generic class that is never used is only parsed
* `class Sorted( of T ) where IsOrdered( T )` says what has to be true of the types.  Unlike a function's, a `false` one is a compile error, except in `std.refl.valid`, as there is no other class to choose.  Its member functions can have a `where` about `T` as well, and then exist only for the types it is `true` for
* A class can also be given numbers, which are always `Int64`:
  ```basic
  class Matrix( of T, Rows as Int64 const, Columns as Int64 const )
      var items as T[const Rows * Columns]
  endclass

  var m as Matrix( of Float64, 2, 3 )
  ```
  * The number is a constant that the compiler can work out, such as `2 * Count` or a call of a function.  Each number makes its own class, up to 1000 for one generic class.  Nested generic class instantiations are limited to a depth of 16
  * Inside the class `Rows` is a constant.  Where `M` is a name for the type `Matrix( of Float64, 2, 3 )`, `M.Rows` is its number and `M.T` its type
  * For a type parameter `T`, `T.name` is also a `const` or an [`alias`](#aliases-in-classes) that its class has.  An `alias` of the class does not reach its `const`s; use the class's own name
  * A function can work them out from its arguments: `function Cells( of T, R as Int64 const, C as Int64 const )( m as Matrix( of T, R, C ) )`
* A `const` of the class is the same for all of its types, so it cannot use `T`.  It is named without the types: `Stack.Limit`
* The member functions of a class made for a `Handle` are `unsafe`, so they can use it.  Safe code can call the ones that do not take or return a `Handle`
* `of` is only a keyword there, so it can also be a name

#### Types Worked Out From Arguments
`function Name( of T, U )( ... )` has types that each call's arguments decide:
```basic
class Pair( of A, B )
	var first as A
	var second as B
endclass

function Total( of T )( values as T[] ) as T
	var total as T
	foreach value in values
		total = total + value
	next
	return total
endfunction

function MakePair( of A, B )( a as A, b as B ) as Pair( of A, B )
	var result as Pair( of A, B )
	result.first = a
	result.second = b
	return result
endfunction

function Main( ) as Int32
	var p = MakePair( "a", 2 )
	std.io.println( Total( { 1.5, 2.0 } ) )         ' 3.5: T is Float64
	std.io.println( std.refl.typename( p ) )        ' Pair( of String, Int64 )
	return 0
endfunction
```
* Each type is found by matching the parameters' types with the arguments', so every one has to be used in a parameter's type.  A type that cannot be, such as one only the result uses, is a [type parameter](#type-parameters) that the call gives: `T as Type const`.  A function can have both
* The types are never written in the call
* Arguments that use the same type have to agree: `Int32` and `Int64` variables for two `T`s are a compile error.  A number's literal takes the type the other arguments give, and `1` and `2.5` alone do not agree, as in `1 + 2.5`
* Functions, member functions, constructors, `operator ()` and operators other than `[]`, `[]=` and `as` can have them, e.g. `operator =( of T )( a as Stack( of T ), b as Stack( of T ) ) as Boolean`.  They can have a `where`
* When several functions match, a parameter declared with the argument's own type is the best match, then one it converts to, then `T[]` or `Stack( of T )`, then `T`, then an untyped parameter

### Loops
* `for counter = start_expr to {const} last_expr {step {const} step_expr}`...`next`
  * Like a C++ `for` loop: `var counter = start_expr`, then the loop body runs until the counter reaches `last_expr`, and each iteration ends with `counter = counter + (step_expr)`.  `step` defaults to 1
  * The counter has the type of `start_expr`.  `last_expr` and `step_expr` must be that type or implicitly convertible to it, so an unsigned counter can only count up
  * `last_expr` is exclusive in both directions: a positive `step` stops before reaching it counting up, a negative `step` stops before reaching it counting down
  * The counter is never stepped past `last_expr`, so it cannot overflow.  The loop ends when the next step would reach or pass it, `counter < last_expr <= counter + step_expr` counting up.  The checks are the prelude's `__WithinBoundary` and `__CrossesBoundary`
  * `last_expr` and `step_expr` are evaluated once per iteration.  A `step` of 0 is a precondition violation
  * `const` before `last_expr` or `step_expr` evaluates it once, before the loop, and the loop uses that value throughout, e.g. `for i = 0 to const s.size()`.  Changing what it was computed from inside the loop does not change it.  The default `step` of 1 never changes
  * The counter is declared by the loop and is not visible after `next`
  * `continue` still updates the counter by `step` before the next iteration
* `foreach element in group`...`next`
  * `group` is an array, or a class with `function size( ) as Int64` and `operator []( index as Int64 )` (see [Indexing](#indexing))
  * When `group` is a multidimensional array, every element is visited, with the last index changing fastest
  * When `group` is a class, changing `element` needs its matching `operator []=`.  Without one, `element` is read-only and changing it is a compile error
  * `element` acts like `group[N]`, where `N` is the index of the current element: reading it reads that element, and assigning to it, or calling methods on it that change it, changes that element in `group`
  * `element` only exists for the loop body; `var y = element` copies
  * The loop behaves as if it were an indexed loop whose condition is `N < group.size()`, with `group.size()` evaluated before every iteration.  Changing the size of `group` in the loop body is allowed: appended elements are visited, and removing an element at or before `N` means the element that moves into position `N` is skipped
  * A `group` that is not a variable, or a member or element of one, such as a function's result, is evaluated once and kept until the loop ends.  So is a `group` reached through an element of a class, as that element is a copy
* `while condition`...`wend`
* `repeat`...`until condition`
* `loop`...`endloop` loops until a `break`, `return` or `throw`
* `break` leaves the innermost loop.  `continue` starts its next iteration

### Flow Control
* `if...then...{elseif...then}...{else}`...`endif`
* An `if` or `switch` on a constant is decided when compiling.  Constants are literals, `const`s, comparisons of them, and `not`, `and`, `or` and `xor` of those.  Text counts as a constant only when it is ASCII, since other text is compared by Unicode's rules when the program runs
  * Every branch is checked, as the names and types are the same on every target, but only the one taken is generated.  So a branch for another target can use what only that target has, such as its system calls or, later, its assembly
```basic
unsafe function ProcessId( ) as Int64
  if std.target.os = "linux" and std.target.arch = "x86_64" then
    return std.sys.syscall( 39 )
  elseif std.target.os = "linux" then
    ' AArch64 and RISC-V share Linux's generic numbers
    return std.sys.syscall( 172 )
  endif
  return -1
endfunction
```
* `switch expression`...{`case values`...BLOCK}...{`default`...BLOCK}...`endswitch`
  * `expression` can be of any type that supports `=`, including `String`
  * A `case` can list several values, `case 1, 2, 3`, or a range, `case 1 to 5`
  * A range includes both ends.  A constant range whose first value is larger than its last, such as `case 5 to 1`, matches nothing and is a compile error
  * A duplicate constant value in more than one `case` is a compile error for `enum`s, type switches, and integer switches that use a jump table
  * On an `enum`, every value needs a `case` unless there is a `default`.  See [Enums](#enums)
  * There is no fallthrough.  An empty `case` is a compile error; list the values together instead
  * When every `case` value is a constant integer and every range spans fewer than 256 values, `switch` compiles to a jump table; otherwise it is lowered to an `if`...`elseif` chain
  * A value that is not a number or a `Boolean`, such as a `String`, is compared with its `operator =`, and a range with `operator <=`, in the order the `case`s are written.  A value that is made, such as a function's result, is made once and kept until the `switch` ends
* `switch e`, where `e` is an `Any`, has types as its `case` values, and runs the `case` for the type of the error, e.g. `case ErrorType` or `case String, Int64`.  In a `case` with one type, `e` has that type
* `switch std.refl.typeof( expression )` also has types as its `case` values.  The `case` for the expression's type is chosen when compiling, and the expression is not evaluated.  The others are not checked, so in a generic function each can use what only its type has

```basic
try
  ReadSettings( )
catch( e as Int16 )
  ' Before the catch for anything, so it handles an Int16
catch( e )
  switch e
  case ErrorType
    std.io.print_error( e.message( ) )
  case String, Int64
    std.io.print_error( "Unexpected text or number" )
  default
    throw e
  endswitch
endtry

function Describe( value ) as String
  switch std.refl.typeof( value )
  case Int32, Int64
    return "integer " + value as String
  case String
    return "text " + value
  default
    return "something else"
  endswitch
endfunction
```

### Functions
* `noinline function` keeps a function from being inlined into its callers, at every `-O` level.  It applies to functions, methods, constructors, destructors and `operator`s, after `private` or `public` and before `unsafe`: `private noinline unsafe function f( )`.  It cannot be used on a `macro`, which is always expanded, or on a `declare function`, which has no body
* `std.optimization.noinline( f( x ) )` keeps one call from being inlined, and gives its result.  It is built into the compiler, not a function, and takes one call of a function, method, constructor or lambda.  Calls within its arguments are not affected.  An `alias opt = std.optimization` shortens it
* Neither makes a call happen: the optimizer can still remove a call whose result is not used, or work out one whose arguments are constants
* `macro square( x as Int32 ) as Int32` … `endmacro` expands the checked body at every call, even with `-O0` or `-fno-inline`.  Methods can also use `macro`.  Normal parameter rules apply, including `mutable`.  Arguments are evaluated once, and what is declared inside is private to the macro and is cleaned up when it ends, as with a function.  Put `private`, `public` and `unsafe` before `macro`.  A cycle of calls through only macros cannot be expanded.  `Main` cannot be a macro.  `macro` and `endmacro` are keywords, so they cannot be names
* The library's functions and methods have snake_case names, e.g. `std.io.read_text`.  Its types have PascalCase names, e.g. `Optional`, `std.io.File` and `std.numeric.ParseResult`.  `Main` starts with a capital too
* A program's functions and constants can have the same names as the library's.  The program's own function is chosen when both match a call as well, and the library's own code never uses the program's.  It does use the program's operators, e.g. `<` to sort
* `function identifier( {parameter{, parameter...}} ) {as ReturnType}` ... `endfunction`
* If the return type is omitted, all return statements in the body must return the same type

### Operators
* Basically supports infix/prefix functions 
* Either a prefix unary op or a binary infix op
* `operator identifier( parameter{, parameter} ) {precedence N} {as ReturnType}` ... `endoperator`
* `precedence N` places a user operator at any level of the table below.  Without it, a binary operator has the precedence of binary `+` and `-`, and a prefix operator that of unary `+` and `-`
* Operators group left to right, except `**`, which groups right to left
* Classes can define the builtin operators, e.g. `+` for a `Point`
* Operators are always global, except the index operators `[]` and `[]=` (see [Indexing](#indexing)), `operator ()` (see [Callable Objects](#callable-objects)), and `operator as Type` (see [Conversions](#conversions)), which are declared in a class

Operator Example

```basic
operator CONCAT( lhs as String, rhs as String ) as String
  var result = lhs
  result.append( rhs )
  return result
endoperator
```

Then to use it

```basic
var p1 = "Hello"
var p2 = "World"
var s = p1 CONCAT " " CONCAT p2
```

The precedence, from tightest to loosest

| Operators               | Description                           |
|-------------------------|---------------------------------------|
| `**`                    | 1  - Exponent                         |
| `+` `-` `!`             | 2  - Unary identity, negation, and bitwise not |
| `*` `/` `%`             | 3  - Multiplication, division and remainder |
| `+` `-`                 | 4  - Binary addition and subtraction  |
| `<<` `>>`               | 5  - Bit shift                        |
| `&`                     | 6  - Bitwise and                      |
| `^`                     | 7  - Bitwise exclusive or             |
| `\|`                    | 8  - Bitwise or                       |
| `<=>` `cmp`             | 9  - Three way comparison             |
| `=` `<>` `<` `<=` `>` `>=` | 10 - Comparison                    |
| `not`                   | 11 - Logical not                      |
| `and` `and_nss`         | 12 - Logical and                      |
| `xor`                   | 13 - Logical exclusive or             |
| `or` `or_nss`           | 14 - Logical or                       |

* The symbols `!` `&` `^` `|` are bitwise only.  The keywords `not` `and` `xor` `or` are logical only and take `Boolean` operands
* `**` is integer exponentiation, defined in the prelude.  Unlike `n.pow( e )` (which traps on negative exponents), a negative exponent with `**` returns `0`
* `and` and `or` short circuit.  `and_nss` and `or_nss` always evaluate both operands
* `as` binds tighter than any operator, like a cast: `a * b as Float64` converts only `b`.  A unary minus before a number is part of the literal, so `-128 as Int8` converts -128.  An operator that binds tighter than negation still applies first: `-2 ** 2` is `-( 2 ** 2 )`.  `is` has the precedence of the comparisons
* `<=>` and `cmp` bind tighter than the comparisons, so `a <=> b < 0` and `0 > a <=> b` both compare the result of `<=>`

### Parameters
* A parameter is written `ident {as Type} {mutable} {= default_value}`
* Parameters to functions and operators behave as if they were copies and never mutate the original argument (see [Value and Lifetime Model](#value-and-lifetime-model)).  A function that changes a parameter, or stores it, e.g. in a member, owns it, so an argument that is not used again is moved into it rather than copied
* If mutation of the passed argument is needed, mark the parameter `mutable`; it is then a mutable reference to the argument
* An element of an array cannot be passed to a `mutable` parameter when the same call passes the array itself to another `mutable` parameter, as changing the array's size would move the element.  This is a compile error
* If the parameter is untyped, it will act like a generic that matches the type passed to it.  The validity of the syntax depends on the type passed and the operations it requires.

```basic
function foo( value as String mutable, count as Int64 = 1 )
    ' ...
endfunction
```

#### Contracts
A named function, method, constructor or operator can start with one or more `Pre` and `Post` conditions. A constructor's `Pre` runs before `self` is initialized and can only read its parameters and constants; its `Post` can read `self` and its members.

```basic
function First( values as Int32[] ) as Int32
    Pre( values.size( ) > 0 )
    Post( Result = values[0] )
    return values[0]
endfunction
```

* The caller checks each `Pre` in order after evaluating and converting the arguments. The function can assume these conditions on entry.
* On a successful return the function checks each `Post` in order, after computing `Result` and before destroying locals and parameters. A function without a result also checks its postconditions when it reaches `endfunction`. Throwing out of the function skips these checks. For prelude and `std` functions, callee-side `Post` checks run by default at `-O0` and are assumed-only at `-O1` and higher (overridable with `--check-std-post` / `--no-check-std-post`).
* A `Post` condition or message argument can use `old( expr )` to refer to a copyable value captured at function entry (before the body runs). `old( )` cannot be nested, cannot appear in `Pre` or `Invariant`, and cannot read `Result`.
* A `class` (other than `layout union`) can declare one or more `Invariant( condition [, message [, args...]] )` clauses when all of its `var` members are `private`. Invariants are checked after constructors and at normal exit of public mutating methods, and assumed at entry of public methods and destructors (private methods are skipped so mutating methods can use private helpers while restoring the invariant).
* Parameters in a `Post` have their final values, including changes to private copies. A pending `finally` can still change those values during cleanup. The caller only assumes conditions that remain valid after cleanup.
* A false condition is a precondition violation, including in optimized code and during constant evaluation. A clause can end with a string literal message, and up to three signed integer arguments (up to 64 bits) for `{}` placeholders in it, e.g. `Pre( index >= 0 and index < values.size( ), "index {} out of range for size {}", index, values.size( ) )`.
* Conditions and message arguments must be read-only, non-throwing expressions. They can call any read-only, non-throwing function, method, constructor or overloaded operator that does not mutate parameters or objects, perform I/O, system calls, inline assembly, task operations, or foreign `lib` calls (other than `String`'s internal allocator), and does not recursively invoke the same function's contract. Simple read-only expressions (built-in operations, numeric conversions, constants, parameters, fields, array indexing and queries, `String.size( )`, single-return read-only getters, and scalar `old( )` values) are also assumed by the optimizer on the other side of the call; general pure calls and object `old( )` captures run only on the check side.

#### Packs
* `...name` as the last parameter is a pack: the rest of a call's arguments, which can be none
* As for an untyped parameter, the function is made for each call's arguments.  `...name` takes arguments of any types, and is made for each combination of them.  `...name as Type` takes arguments of that type, widening them as a `Type` parameter does, and is made for each number of them
* `foreach value in name` runs its body for each argument in order, with `value` having that argument's type.  The body is copied for each argument when compiling, so each copy can use what its argument's type has, e.g. with `switch typeof( value )`
* `name.size( )` is the number of arguments
* `...name` as an argument passes the pack on: its arguments become the call's, each with its own type
* A numeric literal in a pack that is only passed on or counted stays a literal, so the function that finally takes it gives it its type, as if it were written in that call: `1` passed on to an `Int32` parameter is an `Int32`, and `300` passed on to a `UInt8` one does not fit.  The function is made for each such literal's value.  When a `foreach` uses the pack, its arguments are values with their own types, so `1` is an `Int64` there
* `break` and `continue` work in a `foreach` over a pack as in any loop: `continue` goes on to the next argument and `break` skips the rest
* Member functions and constructors can have packs
* A pack cannot be `mutable` or have a default value, and a function with a pack cannot have default values

```basic
function Sum( ...values as Int64 ) as Int64
  var total = 0
  foreach value in values
    total = total + value
  next
  return total
endfunction

function Describe( ...args ) as String
  var text = ""
  foreach value in args
    text = text + value as String + " "
  next
  return text
endfunction

function Main( ) as Int32
  var small = 2 as Int8
  std.io.println( Sum( 1, small, 3 ) )             ' 6
  std.io.println( Describe( 1, "two", 3.5 ) )      ' 1 two 3.5
  return 0
endfunction
```

### Comments
* `'` or `REM` (case-insensitive, as a word) starts a comment that runs to the end of the line, whether at the start of a line or after code

### Classes
* Classes can contain `FUNCTIONS` and variables
* `class identifier`...{Variables}...{BODY}...`endclass`
* Class member variables are always typed
* A class can also have `const`s and [`alias`es](#aliases-in-classes)
* Class functions with the same identifier as the type are constructors
  * `Point( 1, 2 )` makes a `Point`.  The member variables' initializers run first, in declaration order, then the constructor
  * A class that declares no constructors gets an implicit one that takes no arguments.  A class that declares any has only those
  * `var p as Point`, and a member variable with no initializer, use the constructor that takes no arguments; it is an error when there is none
  * Copying always copies each member variable, and runs no other code, so `Point( p )` is always a copy.  Moving an object copies its bytes and runs no code
  * A class that holds a `Handle`, or a member or array of a class that cannot be copied, can only be moved (see [Value and Lifetime Model](#value-and-lifetime-model)).  A copy that is not a move is a compile error that says why the value is not moved, e.g. it is used again later, or it is a member.  Read-only and `mutable` parameters, `foreach` over an array of them, `pop` and `take` need no copy
  * Such a class can allow copies with a copy constructor, an `unsafe` constructor that takes just the class, e.g. `unsafe function File( other as File )`.  It copies what the `Handle` refers to, or is how a class whose `Handle` is not its own says it can be copied.  Only such a class has one
  * Assigning to an object builds the new value first, then destroys the old one and moves the new one in, so `p = p` is safe
* To refer to an objects member variables/functions use the dot notation
e.g
`my_obj.x = 5`
* To refer to current class members use `self`.  `self` follows the parameter rules: a function that does not change any members sees `self` as read-only
* Inside a class's functions, a member's name on its own is that member of `self`, unless a variable or parameter has the same name.  A member function's name on its own calls it on `self`
* Members are `public` by default.  `private` before a member variable or function makes it accessible only to the class's own functions.  `public` can be stated explicitly.  The modifier applies only to the declaration it precedes
  e.g. `private var x = Int32()`, `public function size() as Int64`
* `private cache var` declares a cache: a member that remembers what can be worked out again from the others, such as a count.  Changing a cache does not change its object, so a function that only changes caches can be called on a read-only object, and a read-only parameter it is called on is not copied.  A cache must be `private`.  It is copied with its object, and (like other `private` members) is left out of reflection-based formatting outside the class
* Code needed to cleanup after the class goes into a parameterless function that is named after the class identifier prefixed with a `~`.  An exception that escapes a destructor terminates the program
* There is no inheritance and there are no static members
* A class cannot contain itself, directly or through other classes.  An array of it is allowed, e.g. `var children as Node[]` in `class Node`, as the array's elements are on the heap.  Recursive data uses arrays
* How a class's member variables are put in memory is unspecified, so the compiler can choose what is best with its knowledge of the whole program.  Safe code cannot observe it, and `std.refl.members( T )` gives them in declaration order whatever the memory
  * A class with no member variables has zero bytes of inline storage. A fixed array of such objects also has zero bytes of element storage. Zero-sized objects have no distinct-address guarantee. An explicitly aligned local can affect stack padding while its type keeps the same size.
* `class Name layout c` gives a class the memory of a C struct instead, for foreign code (see [Foreign Function Interface](#foreign-function-interface))
* `class Name layout union` puts its member variables all at the same place (see [Unions](#unions))
* Default text formatting for `std.format` and `std.io.print` is written once, in the prelude, using reflection over a class's members unless the class defines `operator as String`.  Classes do not have an automatic `as String` conversion or default `operator =`

Class example

```basic
class Point
  ' Variables 
  var x = Float64()
  var y = 0.0
  
  ' Class body
  function Point()
    ' One can optionally do things in the default ctor here.
  endfunction
  
  function ~Point()
    ' Put class cleanup here
  endfunction
  
  function Point( x, y )
    self.x = x as Float64
    self.y = y as Float64 
  endfunction
endclass
```

Here is a class with 2 members `x` and `y`. The constructor is generic and tries to convert the parameters to `Float64`

### Errors
A function that cannot do what it was asked throws an error, and a `try` around the call catches it:
```basic
class ParseError
	var line = 0

	function ParseError( at as Int64 )
		line = at
	endfunction

	function message( ) as String
		return std.format( "bad line {}", line )
	endfunction
endclass

function Parse( line as Int64 ) as Int64
	if line = 2 then
		throw ParseError( line )
	endif
	if line = 3 then
		throw "unexpected end"
	endif
	return line * 10
endfunction

' Has nothing about errors.  They pass through it
function Load( line as Int64 ) as Int64
	return Parse( line ) + 1
endfunction

function Main( ) as Int32
	for line = 1 to 4
		try
			std.io.println( "{}", Load( line ) )
		catch( e as ParseError )
			std.io.println( "caught {}", e.message( ) )
		catch( e )
			std.io.println( "something else, a String: {}", e is String )
		finally
			std.io.println( "done with {}", line )
		endtry
	next
	return 0
endfunction
```
This prints
```
11
done with 1
caught bad line 2
done with 2
something else, a String: true
done with 3
```
When an error is thrown, in order:
1. The value is made, and put where the `catch` will find it
2. Each function it leaves destroys its variables, the last made first, and returns to its caller
3. In the function with the `try`, the variables of the `try` are destroyed, and the first `catch` for the error's type runs.  With none, the error goes on
4. The `finally` runs, after the `catch`, or before the error goes on

#### Rules
* Errors are communicated via exceptions that are thrown via `throw value`.  Any type can be thrown
* The error is caught via `try`...BLOCK...`catch{( error_variable {as Type} )}`...`finally`...BLOCK...`endtry`
  * There can be multiple `catch` clauses; the first whose type matches the thrown value handles it, so a `catch` for a type before a `catch` for anything handles that type
  * A `catch` without a type, or with `as Any`, catches anything and must be the last.  The error variable then has the type `Any`, which holds the error with its type.  `Any` can only be used as the type of a `catch` error variable
  * An `Any` can be thrown again, tested with `e is Type`, or be the value of a `switch` whose `case`s are types (see [Flow Control](#flow-control)).  Nothing else can be done with it, such as giving it to a variable or a function
  * Throwing an `Any`, e.g. `throw e`, is the same as throwing the original value with its original type
* `throw` with no value inside a `catch` rethrows the caught value
* The error propagates up the stack until it is caught.  Destructors are run as it leaves each scope
* An error that escapes `Main` prints the name of its type, and the result of its `message()` function if it has one, to standard error, e.g. `Error: ErrorType: Cannot open notes.txt: No such file or directory`.  A [stack trace](#stack-traces) follows if the type has one.  The program exits with code 1, after the destructors have run
* A `finally` runs however its `try` is left: at its end, by an error, or by `return`, `break` or `continue`.  The objects of the `try` are destroyed before it runs.  It cannot itself throw, `return`, or `break` or `continue` out of it, as it also runs while an error leaves
* What runs while an error leaves, or what the compiler calls on its own, cannot throw: destructors and copy constructors.  An error in them must be caught inside them.  So far the same goes for default constructors and the values of member variables, which arrays and classes use to make objects
* A constructor that throws has not made its object: its destructor does not run, but its member variables are destroyed
* A thrown value is an ordinary value.  Like other objects, it is constructed at the highest point in the stack needed to ensure its lifetime, i.e. in the frame that catches it, taking rethrows into account.  Throwing a `mutable` parameter throws a copy
* Bugs and precondition violations, such as an out of range index, `pop()` on an empty array, or running out of memory, are not exceptions.  They stop the program where they happen, with a trap instruction, so no `catch`, `finally` or destructor runs.  What it was and where is printed to standard error first, e.g. `orders.bas:4: Int32 overflow in Total`:
  * One about a range has the numbers, e.g. `orders.bas:7: index 10 out of range for size 3 in Main`.  In a compile error, when it is reached while working out a constant, it does not
  * One in the library, such as `value( )` of an `Optional` with nothing, names the line of the program that called the library: `orders.bas:9: no value in Optional( of Int64 ).value`
  * `precondition_violation( message )` stops the program for a bug that a program finds itself, with a `String` that says what is wrong, e.g. `precondition_violation( std.format( "{} is more than {}", n, limit ) )`.  The message can be left out.  When it is reached while working out a constant, it is a compile error with the message
  * One in a destructor, a copy constructor or what the compiler makes, such as the copy of an array when there is no memory, may only say what it was
  * It needs neither `-g` nor `-O0`.  `--no-trap-messages` leaves the messages, and the program's file names, out of the program
* A `return` in a `try` works out its value before the `finally` runs, so changing a variable there does not change what is returned
* A function does not say what it throws.  The compiler works it out, and one whose `catch`es are for everything that can reach them cannot throw
* An error passes through a lambda or any other callable, as through a function.  One that leaves a task is thrown where the task is [waited for](#tasks)

#### ErrorType
`ErrorType` is a class in the prelude for simple errors.  It is not special to the language.  The prelude's file functions throw it

```basic
class ErrorType
	var code = -1 as Int32
	private var text = ""

	function ErrorType( )
	endfunction

	function ErrorType( message as String, code as Int32 )
		self.code = code
		text = message
	endfunction

	function ErrorType( message as String )
		text = message
	endfunction

	function ErrorType( code as Int32 )
		self.code = code
	endfunction

	function message( ) as String
		return text
	endfunction
endclass
```

#### Stack Traces
An error type chooses to have a stack trace, by having a `std.StackTrace` as a member variable.  `std.TracedError` is one that does:

```basic
function Load( path as String ) as Int64
	throw std.TracedError( "Cannot load " + path )
endfunction

function Main( ) as Int32
	return Load( "orders.txt" ) as Int32
endfunction
```
Nothing catches the error, so it prints
```
Error: std.TracedError: Cannot load orders.txt
  orders.bas:2 in Load
  orders.bas:6 in Main
```

| Name | Description |
|------|-------------|
| `std.refl.stack_trace( calls )` | An empty trace, which keeps up to `calls` places, 128 when it is left out |
| `trace as String` | A line for each place, as above |
| `trace.size( )`, `trace.is_empty( )` | How many places it has |
| `std.TracedError( message, code, calls )` | An error with `message( )`, `code` and `stack_trace( )`, its trace as a `String`.  `code` is -1 and `calls` 128 when they are left out |

* The trace is filled in as the error returns: the place of the `throw`, and then that of each call it leaves.  In a `catch` it goes from the `throw` to the call in that `try`, and has nothing of what called the function with the `catch`.  Throwing the same error again goes on with its trace
* A class of your own has one with `var trace = std.refl.stack_trace( )`.  A `std.StackTrace` that is not made with `std.refl.stack_trace` stays empty.  An uncaught error prints the result of its `stack_trace( ) as String`, when it has that function, after its `message( )`
* `calls` can be a `const` of the program, such as `std.TracedError( "Cannot load", 2, trace_calls )`, to choose for all of it.  With 0 there is no trace, and with 1 only the place of the `throw`
* It has the program's own functions, however the program is optimized, and needs no `-g`.  The library's are left out.  That of an error that leaves a [task](#tasks) goes on where the task is waited for
* Only errors with a trace pay for one.  Each call that the error leaves adds a place, a pointer to a constant.  A function that can pass on such an error also keeps the error's address during the call, which is about a nanosecond for each call even when nothing fails, and its code is larger, so LLVM may not inline a small one that it otherwise would.  Errors without a trace, such as `ErrorType`, cost the same as if there were no traces

#### Implementation
Errors are returned, as results are.  Nothing unwinds the stack, and there are no tables that say how to.

The compiler sees the whole program, so it knows the types that each function can throw.  One that can throw differs from others in two ways:
* It returns a flag, whether it failed, next to its result
* It has a hidden last parameter, a pointer to the error slot, which is where it puts an error

`Load` above becomes this LLVM IR, a little shortened:
```llvm
define internal { i64, i1 } @"Load(Int64)"(i64 %line, ptr noalias %error) {
  %0 = call { i64, i1 } @"Parse(Int64)"(i64 %line, ptr %error)
  %1 = extractvalue { i64, i1 } %0, 0
  %failed = extractvalue { i64, i1 } %0, 1
  br i1 %failed, label %failed3, label %ok

failed3:                          ; destroys its variables, if it has any
  ret { i64, i1 } { i64 poison, i1 true }

ok:
  %2 = add i64 %1, 1
  ...                             ; returns { %2, false }
}
```
* **The flag** is the only thing a caller looks at.  It is an `i1`, usually in a register next to the result, so a call that does not throw reads and writes no memory for errors.  A function without a result, or whose result is an object, which is returned through a pointer, returns just the flag
* When the flag is set the result means nothing.  The caller destroys its variables, then goes to its `catch`, or returns with its own flag set
* **The error slot** holds the error and a number for its type, its tag.  It is big enough for the largest type the program throws, and is in the frame of the function whose `try` catches the error, or in `main` for one that escapes `Main`
* The slot is only written by a `throw`, and only read where an error is caught.  It is not cleared, so it can still have an error that was caught before.  The flag says whether there is one, not the tag
* The functions between the `throw` and the `catch` pass the pointer on.  They never move or look at the error, so a large one costs them no more than a small one
* A `catch` compares the tag with its type's, and moves the error out of the slot into its variable.  An `Any` is a copy of the whole slot, with the tag, which is what `is` and `switch` test
* The branch on the flag is marked as unlikely, so the code for errors is out of the way of the rest
* A `catch` for a type that nothing in the program throws makes no code

What it costs:
* A function that cannot throw has no flag, no hidden parameter and no checks.  A program that never throws has none of this
* A call that can throw has one test and branch after it, whether or not it does
* Throwing costs about what returning does, for each function the error leaves.  A C++ exception costs nothing until it is thrown, then a microsecond or more, so errors here can be used for what happens often
* The state of a [task](#tasks) is kept after its function has returned, so its tag is what says whether it failed.  A C function has no flag to return, so a function given to C cannot throw

### Static Reflection
* Reflection is done at compile time and has no runtime cost.  [`std.refl.stack_trace`](#stack-traces) is the exception, as it makes an object.  There is no explicit compile time code; the compiler works out what can be evaluated at compile time
* When type information alone decides an `if` condition, the branch not taken is discarded and is not type checked.  This allows generic code to use members that only some types have.  The condition can mix `is` with run time tests: in a generic function called with an integer `x`, `x is Float64 and x < 0.5` is `false` without checking `x < 0.5`
  * The short circuiting `and` and `or` do not check an operand they never reach.  `and_nss` and `or_nss` evaluate both operands, so both are checked
  * The parts of a condition that type information does not decide still run: in `Count( ) and x is Float64`, `Count( )` is called
* The reflection queries are in `std.refl`.  `alias refl = std.refl` shortens them to `refl.typeof( x )`
* A query about a type takes a type, such as `Int32[]` or `std.refl.typeof( x )`.  `typename` and `hasmember` take a value or a type

| Query | Description |
|-------|-------------|
| `std.refl.typeof( x )` | The type of `x`, used where a type is written: `var y as std.refl.typeof( x )`, `alias T = std.refl.typeof( x )`, `std.refl.typeof( x )[]` or a `case`.  `x` is not evaluated |
| `std.refl.typename( x )` | The name of the type of `x`, as a `String` constant, such as `"Int32[]"` or `"std.simd.Float32x4"` |
| `std.refl.hasmember( x, "name" )` | A `Boolean` constant: `true` if the type of `x` has a member variable or member function called `name`, or is a dynamic array, integer, or integer vector with that method (does not match fixed-array methods) |
| `std.refl.members( T )` | The member variables of a class `T`, in declaration order, for use in `foreach` |
| `std.refl.member_functions( T )` | The names of the member functions of a class `T`, each once, for use in `foreach` |
| `std.refl.member( value, m )` | In a `foreach` over `std.refl.members`, the member of `value` that `m` stands for.  It can be read, assigned to and passed as `mutable` |
| `std.refl.elementtype( T )` | The element type of an array type, used where a type is written |
| `std.refl.rank( T )` | The number of dimensions of an array type, as an `Int64` constant |
| `std.refl.bits( T )` | How many bits a number, `Boolean`, `Byte`, `Char8`, `CodePoint`, `Handle`, or `enum` type has, as an `Int64` constant |
| `std.refl.alignof( T )`, `std.refl.alignof( x )` | The guaranteed alignment in bytes as an `Int64`. For a type, this is its target ABI alignment. For a local with `align(N)`, it is the local's declared alignment. A dynamic array type gives its element type's ABI alignment, and a dynamic array value queries its buffer at runtime. |
| `std.refl.isclass( T )` | A `Boolean` constant: `true` if `T` is a class |
| `std.refl.copyable( T )` | A `Boolean` constant: `true` if a `T` can be copied, and not only moved.  `std.refl.valid` does not know this, as whether a use is a copy or a move is decided later |
| `std.refl.sendable( T )` | A `Boolean` constant: `true` if a `T` can be given to another thread, as nothing it holds can be shared with what stays.  A `Handle` cannot, nor a class with a copy constructor, whose copies can refer to the same thing, nor anything that holds one.  A class that holds a `Handle` and can only be moved is its only owner, so it can.  A class with a copy constructor can say that its copies are safe to use in several threads, see [Sendable Classes](#sendable-classes) |
| `std.refl.valid( expression )` | A `Boolean` constant: `true` if the expression checks, including the generic functions it calls, for these types.  It is not evaluated |
| `std.refl.value( T )` | Stands for a value of type `T`, without making one, so `T` does not need a constructor that takes no arguments.  It can only be used in what `std.refl.valid` or `std.refl.typeof` asks about, e.g. `std.refl.valid( std.refl.value( T ).Length( ) )` |
| `std.refl.evaluate( expression )` | The expression's value, worked out while compiling (see [Compile-Time Evaluation](#compile-time-evaluation)) |
| `std.refl.can_evaluate( expression )` | A `Boolean` constant: `true` if the expression's value can be worked out while compiling |
| `x is T` | `true` if `x` is of type `T`.  `x` can also be a type, such as a `Type` parameter.  When `x` is an `Any`, inside the `if` branch `x` has type `T` |

* `foreach m in std.refl.members( T )` copies its body for each member when compiling, as a `foreach` over a pack does.  In each copy, `m.name` is the member's name, `std.refl.typeof( m )` its type and `std.refl.typename( m )` its type's name.  `break` and `continue` work as in any loop.  `std.refl.member_functions` gives only `.name`
* `std.refl.valid( a + b )` asks whether an operator, call, conversion or member exists for the types at hand, e.g. `valid( x.Length( ) )` or `valid( Describe( x ) )`.  An error anywhere in checking it, including in the body of a generic function it calls, makes it `false`, and calling that function for real still reports the error
* `typename`, `hasmember`, `rank`, `isclass`, `valid` and `m.name` are answered when compiling, so an `if` on them, or on a comparison of them with a constant, is decided by types: the branch not taken is not checked
* For a dynamic array value, `alignof` reports the allocation alignment of an owned buffer. An empty array reports the alignment it will use for allocation. A borrowed buffer, such as a slice, reports the element type's ABI alignment.
* Reflection sees classes, their member variables and their member functions.  `private` members are only visible to reflection inside the class itself

```basic
alias refl = std.refl

function Describe( value ) as String
	var text = refl.typename( value ) + " {"
	foreach m in refl.members( refl.typeof( value ) )
		text = text + " " + m.name + " = " + refl.member( value, m ) as String
	next
	return text + " }"
endfunction

function Length( value ) as Int64
	if refl.hasmember( value, "Length" ) then
		return value.Length( )
	endif
	return 0
endfunction
```

### Identifier aliases
One can create an alias of a type, a function or a namespace via the `alias` keyword
* `alias new_name = old_name`, e.g. `alias File = std.io.File`, `alias read_text = std.io.read_text` or `alias io = std.io`
* An alias of a type or a function lasts to the end of the block it is in, or is global at the top level.  An alias of a namespace can only be at the top level, and lasts to the end of the source

#### Aliases in classes
A class can have aliases of types.  They are for what else the class is used with, so that generic code can ask a type for it:
```basic
class Stack( of T )
  alias Element = T
  private alias Items = Element[]

  private var items as Items

  function push( x as Element )
    items.append( x )
  endfunction
endclass

class Celsius
  alias Element = Float64
endclass

function Zero( T as Type const ) as T.Element
  return T.Element( )
endfunction

function Main( ) as Int32
  var x = Stack( of Int64 ).Element( 5 )      ' an Int64
  var y as Celsius.Element                    ' a Float64
  std.io.println( "{} {} {}", x, y, Zero( Stack( of Int32 ) ) )     ' 5 0.0 0
  return 0
endfunction
```
* In the class, and in lambdas in it, an alias is used by its name.  Elsewhere it is `Class.Name`, `T.Name` for a type parameter `T`, or `Stack( of Int64 ).Name` for a generic class, whose aliases can be different for each set of types.  An alias of the class works too: after `alias Numbers = Stack( of Int64 )`, `Numbers.Element` is `Int64`
* When what it stands for is a class, its aliases can follow: `T.Rules.Duration`
* After `as` in an expression, `Class.Name` works but `Numbers.Element` and `Stack( of Int64 ).Element` do not, as `x as Type.member` is a member of the converted value.  Use another alias, or `Stack( of Int64 ).Element( x )`
* It can use names that are declared after it, but cannot stand for itself
* `private alias` is only for the class.  Nothing else in the class can have the alias's name
* It can only be an alias of a type, not of a function or a namespace
* `std.refl.valid( std.refl.value( T.Element ) )` is whether a type has one

### Namespaces
Namespaces organize code.  A namespace's name is a prefix of the names declared in it, separated by `.`
* `namespace name` ... `endnamespace`, at the top level or inside another namespace.  The name can be dotted, e.g. `namespace std.io`, which is the same as `namespace io` inside `namespace std`
* A namespace can be opened more than once, in more than one place, each adding to it
* It can hold `class`, `enum`, `function`, `declare`, `const`, `alias` and other namespaces.  An `operator` must be global or in a class, as operators are found by their name and the types they are used with
* Outside its namespace, a name is used by its full name, e.g. `std.io.File`, unless an `alias` gives it a shorter one.  Inside, it can be used on its own: a name is looked for among the variables and class members, then in the namespace it is used in, then in each one around that, and last outside them all.  There is no lookup of names by the types of the arguments
* A namespace's name is not a value, and cannot be used on its own
* A `lib` function declared in a namespace is called by its full name, e.g. `clib.abs( x )`, but the C function it calls keeps its own name, `abs`, or the one given with `alias "c_name"`

```basic
namespace geometry
  class Point
    var x = 0.0
    var y = 0.0
  endclass

  function Width( a as Point, b as Point ) as Float64
    return b.x - a.x
  endfunction
endnamespace

alias Point = geometry.Point

function Main( ) as Int32
  var a as Point
  var b as geometry.Point
  return geometry.Width( a, b ) as Int32
endfunction
```

### Libraries
A library is source that programs share.  `import name` at the start of a file, before everything else, lets that file use it

```basic
' shapes.bas
namespace shapes
  function area( side as Float64 ) as Float64
    return square( side )
  endfunction

  private function square( x as Float64 ) as Float64
    return x * x
  endfunction
endnamespace
```

```basic
' main.bas
import shapes

function Main( ) as Int32
  std.io.println( shapes.area( 2.0 ) )     ' 4.0
  return 0
endfunction
```

* `import shapes` finds `shapes.bas`, or a directory `shapes` whose `.bas` files are all part of the library.  It looks beside what has the `import`, then in each directory given with `-I`, and then in `lib/basically/libraries` where the compiler is installed.  A program can be a directory too: `basically my_program/`, which makes `my_program`, or `my_program.out` when that is the directory itself
* The files of a program or library that is a directory see all of each other's names.  An `import` and an `alias` of a namespace are only for the file they are in
* Everything in library `shapes` is in `namespace shapes`, or in a namespace inside it, so libraries' names never clash.  Only an `operator`, or an `alias` of a namespace, can be outside.  A program that imports a library cannot add to its namespace
* `private` before a `function`, `class`, `enum`, `const`, `alias` or `declare` at the top level keeps it to the library.  Functions of one name are either all `private` or none are
* A library sees only itself, what it imports, and the prelude, never the names of the program that uses it.  What it imports is not passed on: a program that wants to use that has to import it too
* An `operator` in a library needs a parameter of one of the library's own types, as operators have no namespace
* Libraries cannot import each other in a circle
* A library's functions that a program does not use are not checked, other than the member functions of classes that are not generic.  Compiling the library by itself, e.g. `basically -c shapes.bas`, checks all but unused generic ones
* A C library that a library uses with `lib` is linked into programs that use it

#### Standard Library
`namespace std` is always there, apart from these parts of it, which a file that uses them has to import:

| Import | What it has |
|--------|-------------|
| `import std.hash_map` | [`std.HashMap`, `std.HashSet`](#hash-maps) and `std.Entry` |
| `import std.task` | [`std.task`](#tasks) and global `Task( of T )` |
| `import std.time` | [`std.time`](#time) |
| `import std.calendar` | [`std.calendar`](#calendar) |
| `import std.time_zone` | [`std.time_zone`](#time-zones) |
| `import std.bitset` | [`std.Bitset`](#bitsets) and `std.is_unsigned_integer` |

* Names do not change: after `import std.hash_map` it is `std.HashMap`.  Using one without the import is a compile error that says what to import
* They are part of the compiler, so a file or `-I` cannot replace them
* Only the standard library can add names to `namespace std`, use names that start with `__`, or use the compiler's own intrinsics.  Any program can `declare` [LLVM's](#llvm-intrinsics)


## Value and Lifetime Model
* Every object is a value.  `var` copies.
* The only real references are `mutable` parameters.  They exist only for the duration of the call and cannot be stored or returned.
* Everything else behaves *as if* it were copied.  The compiler is free to avoid a copy when the difference cannot be observed:
  * A non-`mutable` parameter may be passed as a read-only reference.  It is copied when the same object is also passed as a `mutable` argument of the same call, e.g. `f( x, x )`, is the object of a member function that changes it, e.g. `s.append( s )`, or is changed by a lambda that the call uses.
  * A function owns a parameter that it changes, or moves on (see below).  The caller gives it its own object: a variable that is moved, a value built for it, such as the result of `f( MakeList( ) )`, or else a copy.  Copies are made once every argument has been evaluated.  The function destroys the object
  * Returned values are built directly in the caller's storage.  Returning a reference returns a copy.
* Moves.  A copy of a variable whose value is not used again is a move.  Moving an object copies its bytes, but not what it owns on the heap, and the moved-from variable is not destroyed.  The rules are part of the language, so that which copies are moves can be relied on:
  * The places that copy are `var b = a`, `b = a`, `return a`, an argument for a parameter the function owns, `append`, `insert`, and the elements of an array literal
  * Only a function's local variables, and the parameters it owns, are moved.  Members, elements, `foreach` elements and parameters the function does not own are copied
  * A copy is a move when, on every path from it, the variable is given a new value, or its scope ends, before it is read again.  Giving a moved-from variable a new value makes it usable again
  * A variable used more than once in the same statement, e.g. `f( a, a )` or `a.append( a )`, is copied
  * In a loop, a variable from outside the loop is copied, unless the next time round gives it a new value before reading it, or the path leaves the loop straight after, e.g. with `break` or `return`
  * When a variable is moved on some paths and not others, a flag records whether it still holds its object.  Its destructor runs only then
* Moves usually move nothing, as objects are placed where they end up:
  * `var b = a` that moves `a`, a variable never given a new value, makes `b` take over `a`'s storage
  * A function whose every `return` returns the same `var` builds it in the caller's storage
  * An argument that moves a variable into a parameter the function owns passes the variable's own storage
* An object's lifetime and location is that of the highest stack frame that uses it, so there is never a use outside of its lifetime.  Variable sized contents, such as those of `String` or a resized array, live on the heap and are owned by that object.
* Destructors run deterministically when an object's lifetime ends, in reverse order of declaration.  Moved-from objects are not destroyed.
* Recursive data uses arrays, such as a tree node's children, or [`std.Box( of T )`](#boxes) for a single optional value on the heap.  A value that may be absent uses the prelude's [`Optional`](#optional-values), which holds it in place, so a class cannot hold an `Optional` of itself
* The compiler always sees the whole program.  [Libraries](#libraries) are distributed as source, and compiled with each program that imports them.

### Local Storage Alignment

`var foo as UInt8 align(8)` aligns the scalar's local storage. `var scratch as UInt8[const 64] align(64)` aligns the inline elements of a fixed array. The argument must be a positive constant power of two in bytes, at least the type's ABI alignment, and within `--stack-limit`. It can depend on compile-time parameters of a generic class or method. `align(N)` applies only to typed local `var` declarations (not `var x = value` or class member variables).

The requested alignment applies to the local's storage. When the value moves to a different slot, as with a return or a lambda that captures a copy, the destination determines the alignment guarantee. For `var bytes as Byte[] align(64)`, the declaration aligns the array descriptor. Use `var bytes = Byte[count] align(64)` to align the heap buffer.

## Program Entry
* `Main` is the entry point of the program.
* A program has exactly one `Main`; more than one is a compile error.  Source without a `Main` is a [library](#libraries), which cannot be made into an executable, only an object file, assembly or LLVM IR
* There are no global variables.  The top level of a program contains only declarations: `class`, `enum`, `function`, `macro`, `operator`, `alias`, `const`, `declare` and `namespace`, after any `import`s.
* `function Main( args as String[] ) as Int32` takes the command line parameters and returns the program's exit code
* `function Main( )` is shorthand for a program that does not look at its command line, and the array for it is not made.  Without `as Int32` it has no result and exits with 0.  `function Main( ) as Int32` returns an exit code
* A command line parameter may not be valid UTF-8, such as the name of a file.  Each byte that is not part of valid UTF-8 becomes U+FFFD, the replacement character.  A way to get the original bytes is planned

```basic
function Main( ) as Int32
  return 0
endfunction
```

## Compiling
`basically hello.bas` compiles `hello.bas` into the executable `hello`.  The compiler uses LLVM to optimize and generate code for any target LLVM supports, then links with the system's C compiler, `cc`

| Option | Effect |
|--------|--------|
| `-o file` | The file to write.  `-` is standard output |
| `-c` | Writes an object file, `hello.o` |
| `-S` | Writes assembly, `hello.s`.  With `-g`, each source line is a comment before its instructions |
| `--emit-llvm`, `-emit-llvm` | Writes LLVM IR, `hello.ll` |
| `-g` | Debug information, to run the program in a debugger.  For a program it is put in a file of its own: `hello.debug` on Linux, `hello.dSYM` on macOS |
| `-gnosplit` | With `-g`, keeps the debug information in the program |
| `-O0` `-O1` `-O2` `-O3` `-Os` `-Oz`, `-O` | How much to optimize, as with clang.  The default is `-O0`; `-O` is an alias for `-O2` |
| `-fasm=att`, `-fasm=intel` | The syntax of the x86 assembly that `-S` writes.  The default is `att`.  `intel` is an error for other targets.  The templates of [`asm`](#assembly) statements are always AT&T, and are written in the syntax asked for |
| `-fverbose-asm`, `-fno-verbose-asm` | Adds LLVM's comments (basic blocks, loops, spills, constant values) to the assembly that `-S` writes, as with GCC and Clang.  The default is `-fno-verbose-asm` |
| `-fno-inline` | Keeps user functions that are not a `macro` from being inlined.  Use `-O2 -fno-inline` in Compiler Explorer to inspect optimized functions separately.  Standard library functions can still inline |
| `--check-std-post`, `--no-check-std-post` | Whether callee-side `Post` checks in prelude and `std` functions run (also controls `std.target.is_debug`).  Enabled by default at `-O0` and assume-only at `-O1` and higher |
| `-ftrapv`, `-fwrapv` | Whether integer arithmetic that overflows stops the program or wraps (see [Arithmetic](#arithmetic)).  `-fno-trapv` is the same as `-fwrapv`.  The default is to stop it with `-O0`, and to wrap otherwise.  Unlike with C compilers, unsigned integers are included |
| `--target=triple` | The target, such as `aarch64-linux-gnu` or `wasm32`.  The default is the machine the compiler runs on |
| `-march=cpu`, `-mcpu=cpu` | The CPU, such as `znver4`.  `native` is the machine the compiler runs on, with all of its features.  It is the default without `--target`, when LLVM knows the CPU, as it does for x86 and most AArch64.  `generic` makes code that runs on any CPU of the target, for programs that are run elsewhere |
| `-mattr=features` | Target features, such as `+avx2,-sse4.1` |
| `--no-trap-messages` | A precondition violation stops the program without printing what it was and where (see [Errors](#errors)), which makes the program smaller |
| `--stack-limit=bytes` | The most bytes one variable or temporary can have on the stack; more is a compile error.  The default is 65536, and 0 is no limit |
| `--const-eval-limit=seconds` | The longest working out one constant while compiling can take; more is a compile error.  The default is 10 |
| `--linker=program` | Links with `program` instead of `cc` |
| `-I dir` | Also searches `dir` for [libraries](#libraries) to `import` |
| `-L dir` | Also searches `dir` for `lib` libraries |
| `-l name` | Also links with a library |
| `-Wl,args`, `-Xlinker arg` | Passes arguments to the linker, as with `cc`, e.g. `-Wl,-rpath,./lib` |
| `--shared-runtime` | Uses the shared utf8proc and runtime libraries that come with the compiler, instead of putting what is needed of them in the program |
| `--allow-reserved` | Allows user code to declare compiler intrinsics and use `__`-prefixed names (intended for testing) |
| `--ast` | Prints the syntax tree as JSON |

* Linking adds a library for each `lib` a program uses, and utf8proc and the runtime library when it needs them.  Those two are linked statically, so the executable runs without them.  With `--shared-runtime` it finds them where they are for the compiler instead (see [Installing](#installing))
* `-l`, `-Wl,` and `-Xlinker` are passed on in the order they are given, before the libraries the program uses.  They have no effect when nothing is linked, e.g. with `-S`
* Source without a `Main` is a library, which cannot be linked yet, so it needs `-c`, `-S` or `--emit-llvm`
* An error says where it is, as `file:line:column`, followed by the line of source.  The column is known for errors in the syntax, and marked with `^`; other errors give the line of the statement.  The compiler stops at the first error and exits with 1.  Warnings are written the same way, and compiling goes on
  ```
  hello.bas:2:13: error: Unexpected token in expression
   2 | 	var x = 1 +
     | 	           ^
  ```
* A program that stops at a [precondition violation](#errors), or with an error that nothing catches, whatever its arguments and input are gives a warning with its line, e.g. `orders.bas:8: warning: the program always stops at a precondition violation: division by zero`
  * It is found after optimizing, so more is seen with `-O2` than with `-O0`, where a variable's value or what a function does with its arguments is not known
  * There is no warning when the program might not get there: when it can end in another way, has a loop that is not known to end, uses tasks, or calls a `lib` function of its own first.  C functions that the library itself uses are known to return
  * Without the messages of violations (`--no-trap-messages`) it does not say which one
* `-g` adds debug information, so that the program can be run in a debugger such as gdb or lldb, stopping on lines of its source and of the prelude, and showing the calls that led there and the values of variables and parameters
  * Debuggers know no Basically, so values are shown, and written in expressions, as C structs: `p.x` is a member.  A `String`'s text is `name.store.text` for up to 22 units, and `(char *)name.store.heap.memory` for more.  An array is its `elements`, `size` and `capacity`, so `values.elements[0]@values.size` shows all of its elements
  * A member function is shown as `Class::Function`, and `self` is the object
  * gdb's `disassemble /s` shows each source line with the instructions made for it, as `-S -g` does
  * The debugger finds `hello.debug` from the program, which names it, when the two are in the same directory.  So the program can be shipped without it.  On Windows it will be a `.pdb` file, which is not implemented yet

### Installing
`cmake --install build --prefix /opt/basically` copies what the compiler needs out of its build directory.  Add `--strip` to leave out the compiler's own debug information

| File | Use |
|------|-----|
| `bin/basically` | The compiler |
| `lib/basically/*.a` | utf8proc, the runtime library and the C++ library it uses, which are linked into programs |
| `lib/basically/*.so` | utf8proc and the runtime library, for working out constants while compiling and for `--shared-runtime` |
| `lib/basically/prelude.bas`, `lib/basically/std` | The source of the prelude and of the [libraries that come with the compiler](#standard-library), for debuggers |
| `lib/basically/libraries` | Not made by installing.  [Libraries](#libraries) put here can be imported by any program |
| `share/doc/basically` | `readme.md` and `LICENSE` |
| `share/basically` | `examples/` and `tests/` |

* The compiler finds `lib/basically` from where it is itself, so the directory that `bin` and `lib` are in can be moved or renamed.  A symbolic link to the compiler works too
* Linking a program needs a C compiler, `cc`, on the machine
* A program linked with `--shared-runtime` stops working when the directory is moved, as does finding the prelude's source when debugging one compiled before

## Core and Standard Library
* As much of the language as possible is written in Basically.  The compiler provides a small core, and everything else is defined in the prelude, `lib/prelude.bas`, which is parsed before user code, and in the [libraries](#standard-library) in `lib/std`, which are parsed when they are imported
* The core is: the primitive types and their operations, `loop`/`break`/`if`/`return`/`try`/`throw` and calls, object lifetime and destructors, arrays and the heap memory they own, termination on bugs, and reflection.  `String` is written in the prelude on top of arrays.  Other control flow is lowered to the core
* The compiler sees the whole program, so code in the prelude is inlined and optimized like any other code
* Input and output, such as printing and files, are written in Basically in the prelude, using FFI
* What is easier to get from C++ than to write in Basically, such as converting floats to and from text with `std::to_chars` and `std::from_chars`, or mapping files into memory, is in a small runtime library, `basically_runtime`.  The prelude calls it with `lib`, so only programs that use it need it
  * `take( value mutable )` moves a value out of a variable, member or element, leaving the default value of its type, e.g. an empty array or a null `Handle`.  `swap( a mutable, b mutable )` exchanges two values.  Both move, so they work for classes that cannot be copied
  * `std.io.print( value )` writes the text of a value to standard output as it is, and `std.io.println( value )` follows it with a new line.  `std.io.println( )` writes just a new line.  They do not keep anything in a buffer, so nothing is lost if the program ends abruptly
  * With more than one argument, the first is a format: `std.io.print( format, ... )` writes `std.format( format, ... )`, and `std.io.println` the same with a new line (see [Formatting](#formatting)).  With one argument nothing is formatted, so printing text that has `{` in it prints it as it is
  * `std.io.print_error( text as String )` writes `text` and a new line to standard error.  `std.io.read_line( )` gives the next line of standard input; it reads one unit at a time, so it never takes more than the line

### Formatting
* `std.format( format as String, ...args ) as String` gives `format` with each `{}` replaced by the text of the next argument, and each `{n}` by the text of argument `n`, counting from 0.  `{{` and `}}` are `{` and `}`.  Arguments do not all need to be used
* A `{` that does not end with `}`, an index past the last argument, a spec that is not one, or a `}` on its own is a precondition violation
* A spec after a `:` lays the text out, as in C++, Rust and Python: `{index:[[fill]align][+][#][0][width][.precision][type]}`, e.g. `{:>8}`, `{:*^10}`, `{:08.3}` or `{1:#x}`
  * `width` is the least number of `Char`s, filled with `fill`, a space unless one is given.  `<`, `>` and `^` put the text on the left, right or in the middle.  Numbers go to the right unless the spec says otherwise, and anything else to the left
  * `+` puts a `+` before a number that is not negative.  `0` puts zeros between a number's sign and its digits, up to the width
  * `.precision` is the number of digits after the point of a float, and the most `Char`s of anything else that is not a number.  An integer has none
  * The type is `x`, `X`, `o` or `b` for an integer in hexadecimal, upper case hexadecimal, octal or binary, which `#` begins with `0x`, `0X`, `0o` or `0b`.  A negative integer is a `-` and its magnitude.  `e` is a float in scientific notation, e.g. `1.234e+03`
  * Without a precision or type, a float is the shortest text that reads back as it, as its `as String` is
  * In place of all but the fill, alignment and width, a spec can have a pattern, which starts with a `%`: `{:%Y-%m-%d}`, `{:>12%d %b}`.  It is for [dates and times](#patterns-for-dates-and-times), and any class with a `format( pattern as String ) as String`, which is given the text from the `%` to the `}`
  * A spec that does not apply to the value, such as `{:.2}` of an integer or `{:x}` of text, is a precondition violation
* When the format is one the compiler can work out, a literal or a `String` constant, `std.format`, `std.io.print` and `std.io.println` check it when compiling: each of the mistakes above is a compile error that says which `{}` and argument it is.  The format is a `const` parameter, so the prelude parses and checks it with [compile-time evaluation](#compile-time-evaluation), and the program uses the parsed format.  A format made when the program runs is parsed and checked then
* The text of a value is:
  * its `as String`, when it has one: numbers, `Boolean`, `String`, vectors, and a class with `operator as String`, which lets a class choose its own text
  * for an array, its elements' texts, e.g. `{1, 2, 3}`
  * for a container, a class with `size( )` and an `operator []` that takes an index, its elements' texts the same way
  * for any other class, its public member variables' texts, by reflection, e.g. `Point { x = 1, y = 2.5 }`.  Members that are classes or arrays are shown the same way
  * a `Byte`'s two hex digits, e.g. `0a`, so a `Byte[]` is `{68, c3, a9}`.  It is not taken to be text; use `bytes as String` for that
  * otherwise its type's name, e.g. `<Handle>`

```basic
class Point
	var x = 1
	var y = 2.5
endclass

class Money
	var cents = 1234

	operator as String
		return "$" + ( cents / 100 ) as String + "." + ( cents % 100 ) as String
	endoperator
endclass

function Main( ) as Int32
	std.io.println( "{} + {} = {}", 1, 2, 3 )                 ' 1 + 2 = 3
	std.io.println( "{1} before {0}", "a", "b" )              ' b before a
	std.io.println( "{} costs {}", Point( ), Money( ) )       ' Point { x = 1, y = 2.5 } costs $12.34
	std.io.println( "[{:>6}] [{:*^7}] [{:08.3}]", 42, "mid", -3.14159 )   ' [    42] [**mid**] [-003.142]
	std.io.println( "{:#x} {:b} {:.2e}", 255, 5, 1234.5 )     ' 0xff 101 1.23e+03
	var text = std.format( "{{{}}}", { 1, 2 } )               ' {{1, 2}}
	std.io.print( text )
	std.io.println( )
	return 0
endfunction
```

### Optional Values
`Optional( of T )` holds a `T`, or nothing.  It is in the prelude, and an ordinary [generic class](#generic-classes) to a program:
```basic
function Find( values as String[], wanted as String ) as Optional( of Int64 )
	for i = 0 to values.size( )
		if values[i] = wanted then
			return std.some( i )
		endif
	next
	return Optional( of Int64 )( )
endfunction

function Main( ) as Int32
	var where_is = Find( { "Bob", "Ann" }, "Ann" )
	if where_is.has_value( ) then
		std.io.println( where_is.value( ) )     ' 1
	endif
	return 0
endfunction
```

| Function | Description |
|----------|-------------|
| `Optional( of T )( )` | Nothing, which is also what a `var` of the type starts as |
| `Optional( of T )( value )`, `std.some( value )` | One that has the value.  `std.some` works the type out |
| `o.has_value( )` | Whether there is a value |
| `o.value( )` | A copy of the value.  With none, it is a precondition violation |
| `o.value_or( fallback )` | A copy of the value, or `fallback` when there is none |
| `o.value_or_throw( error )` | A copy of the value.  With none, it throws `error`, which can be of any type (see [Errors](#errors)).  `error` is made before the call, whether or not it is thrown |
| `o.take( )` | Moves the value out and leaves nothing.  With none, it is a precondition violation.  It works for objects that cannot be copied |
| `o.clear( )` | Destroys the value, if any, and leaves nothing |
| `a = b`, `a <> b` | Two are equal when both have equal values, or neither has one.  For types that have `=` |
| `o as String` | The value's text, or `nothing` |

* The value is held in place, not on the heap.  It is made when one is given, so `T` does not need a constructor that takes no arguments, and only destroyed when there is one
* It can be copied when `T` can, and can be a `const` when `T` can

### Boxes
`std.Box( of T )` is an `Optional( of T )` whose value is on the heap.  It has the same functions (except `value_or_throw`), and `std.box( value )` in place of `std.some( value )`.  It is the size of a pointer, so a class can have a `Box` of itself:
```basic
class Node
	var value = 0
	var rest as std.Box( of Node )

	function Node( value as Int64 )
		self.value = value
	endfunction
endclass

function Main( ) as Int32
	var list as std.Box( of Node )
	for n = 1 to 4
		var node = Node( n )
		node.rest = list
		list = std.box( node )
	next
	while list.has_value( )
		var node = list.take( )
		std.io.println( node.value )     ' 3, 2, 1
		list = node.rest
	wend
	return 0
endfunction
```

* A `Box` owns its value.  Copying it copies the value, and so everything the value has, and it cannot be shared.  A box with nothing in it allocates nothing
* `value( )` is a copy as well, so going through a large structure with it is slow.  `take( )` moves the value out
* Use `Optional` unless the class contains itself, or the value is large and often absent

### Bitsets
After `import std.bitset`, `std.Bitset( of T )` is the bits of an unsigned integer, `UInt8` to `UInt128`, and is the size of one.  Bit 0 is the lowest:
```basic
import std.bitset

function Main( ) as Int32
	var b as std.Bitset( of UInt8 )
	b[7] = true
	b.set_field( 1, 2, 3 )                       ' from bit 1, 2 bits hold the number 3
	std.io.println( "{} {}", b, b.count( ) )     ' 10000110 3
	std.io.println( b.get_field( 1, 2 ) )         ' 3
	return 0
endfunction
```

| Function | Description |
|----------|-------------|
| `std.Bitset( of T )( )`, `std.Bitset( of T )( bits )` | One with no bits set, or with those of a `T` |
| `b[index]`, `b[index] = value` | One bit, as a `Boolean` |
| `b.set_bits( 1, 2, 4 )` | Sets the bits at any number of positions, here giving 22 |
| `b.get_field( first, count )` | The number in the `count` bits that start at bit `first` |
| `b.set_field( first, count, value )` | Puts a number in those bits.  One that does not fit is a precondition violation |
| `b.size( )`, `b.count( )` | How many bits there are, and how many are set |
| `b.any( )`, `b.none( )`, `b.all( )` | Whether any, none or all are set |
| `b.clear( )` | Sets every bit to 0 |
| `b.bits( )` | The bits as a `T` |
| `&` `\|` `^` `!` `=` `<>` | As for `T` |
| `b as String` | The bits as `0`s and `1`s, highest first |

* A bit that does not exist is a precondition violation
* `std.is_unsigned_integer( T )` is the condition on `T`, and can be used in other classes and functions

### Hash Maps
After `import std.hash_map`, `std.HashMap( of K, V )` finds a value by its key.  `std.HashSet( of T )` is only the keys.  Neither has an order

```basic
import std.hash_map

function Main( ) as Int32
	var ages as std.HashMap( of String, Int64 )
	ages["Ann"] = 41
	ages["Bob"] = 27
	std.io.println( "{} {}", ages["Ann"], ages.value_or( "Cy", 0 ) )     ' 41 0
	ages.update_or_insert( "Bob", 0, function( n as Int64 mutable ) n = n + 1 )
	foreach entry in ages
		std.io.println( "{} is {}", entry.key, entry.value )
	next
	return 0
endfunction
```

| Function | Description |
|----------|-------------|
| `m[key]` | A copy of the key's value.  With no such key, a precondition violation |
| `m[key] = value` | Adds the key, or replaces its value |
| `m.find( key )`, `m.value_or( key, fallback )` | A copy of the value as an `Optional( of V )`, or `fallback` when there is none |
| `m.contains( key )` | Whether the key is there |
| `m.insert( key, value )` | Adds the key unless it is there already.  Gives whether it was added |
| `m.update( key, work )` | Calls `work` with the value, which it can change in place when its parameter is `mutable`.  Gives whether the key is there |
| `m.update_or_insert( key, initial, work )` | The same, after adding the key with `initial` when it is not there |
| `m.remove( key )`, `m.take( key )` | Removes the key.  `remove` gives whether it was there, and `take` moves its value out, or is a precondition violation |
| `m.each( work )` | Calls `work` with each key and value, without copying them |
| `m.keys( )`, `m.values( )` | Copies of all of them, as arrays |
| `m.size( )`, `m.is_empty( )`, `m.clear( )` | |
| `m.reserve( count )` | Makes room for `count` keys in all |
| `=` `<>` | Whether both have the same keys with equal values |
| `as String` | Formats as `{k: v, ...}` (or `{v, ...}` for `HashSet`) |

* A `HashSet` has `insert( value )`, `contains`, `remove`, `each`, `values`, `size`, `is_empty`, `clear`, `reserve`, `=`, `<>`, `as String` and `foreach`
* With `String` keys, `contains`, `find`, `value_or` and `update_or_insert` also take the code units, a `Char8[]` or `Byte[]`, such as a [slice](#slices) of a file.  ASCII units are not made into a `String` to look for them, and `update_or_insert` only makes one for a new key.  Units that are not valid UTF-8 are a precondition violation
* A key can be an integer, `Boolean`, `Byte`, `Char8`, `CodePoint`, `Char`, `String`, an `enum`, or a class with an `operator =` and a `hash( ) as UInt64`.  Floats cannot, as `0.0` and `-0.0` are equal and a NaN does not equal itself.  `std.is_hashable( K )` says whether a type has a hash
* Values that are equal must have the same hash.  `std.hash( value )` is the hash of any of those types, or of an array of them, and `std.hash( a, b, … )` of several together:

```basic
class Point
	var x as Int64
	var y as Int64

	function hash( ) as UInt64
		return std.hash( x, y )
	endfunction
endclass

operator =( lhs as Point, rhs as Point ) precedence 10 as Boolean
	return lhs.x = rhs.x and lhs.y = rhs.y
endoperator
```

* The element of a `foreach` is a copy of a key and its value, a `std.Entry( of K, V )`, so it cannot change the map, and both types must be ones that can be copied and made without a value.  `each` has no such limits.  Adding keys in the body can make the loop miss some or visit them twice
* Values that can only be moved can be put in, changed with `update` and moved out with `take`
* Hashes are the same each time a program runs, so someone who chooses the keys can choose ones that are slow to find
* The design is that of Boost's `unordered_flat_map`: keys and values are in one array, in groups of 15 whose hashes are compared at once, and removing a key leaves no marker behind

### Time
After `import std.time`, `std.time.now( )` is the time of a clock that never goes back, to measure how long something takes

```basic
import std.time

function Main( ) as Int32
	var start = std.time.now( )
	std.time.sleep( std.time.milliseconds( 20 ) )
	std.io.println( "took {}", std.time.now( ) - start )     ' such as took 20.071ms
	return 0
endfunction
```

* A length of time is a `std.time.Duration`, from `std.time.seconds( 1.5 )`, `std.time.milliseconds( 20 )`, `std.time.microseconds( 5 )` or `std.time.Duration( nanoseconds )`.  `d.nanoseconds( )` and `d.seconds( )` give it as an `Int64` and a `Float64`
* `now( )` gives a `std.time.Instant`, a [time point](#clocks-and-time-points).  The difference of two is a `Duration`, and any length of time can be added to or taken from one
* As text, a `Duration` is in the largest unit it has one of, `s`, `ms`, `us` or `ns`, with up to 3 decimals.  Others are their count and unit, such as `90min`
* `std.time.sleep( time )` waits at least that long, for a length of time in any unit

#### Units of Time
`Duration` is an alias of `std.time.BasicDuration( of Int64, std.Nano )`.  As in C++'s `std::chrono`, a `BasicDuration( of Rep, Period )` counts with a `Rep` in units of `Period` seconds, and a `Period` is a `std.Ratio( of Num, Den )`:

```basic
import std.time

alias Frames = std.time.BasicDuration( of Int64, std.Ratio( of 1, 60 ) )
alias FloatSeconds = std.time.BasicDuration( of Float64, std.One )

function Main( ) as Int32
	var total = std.time.Hours( 1 ) + std.time.Minutes( 1 )
	std.io.println( "{} {}", total, total as std.time.Seconds )                 ' 61min 3660s
	std.io.println( "{}", std.time.Milliseconds( 1600 ).round( std.time.Seconds ) )  ' 2s
	std.io.println( "{}", Frames( 90 ) as FloatSeconds )                        ' 1.5s
	return 0
endfunction
```

* `std.time` has `Nanoseconds`, `Microseconds`, `Milliseconds`, `Seconds`, `Minutes`, `Hours`, `Days` and `Weeks`, which count with an `Int64`.  A day is always 24 hours.  `Months` and `Years` are the average length of one.  The functions with lowercase names give a `Duration`
* `std.Ratio` needs no import.  It has the names `std.Nano`, `Micro`, `Milli`, `Centi`, `Deci`, `One`, `Deca`, `Hecto`, `Kilo`, `Mega` and `Giga`
* `d.count( )` is the number of units, and `d.abs( )` its absolute value
* `d as Type` converts when nothing can be lost: to a unit that divides the old one, or to a floating point `Rep`.  Anything else is a compile error.  `d.cast( Type )` drops the part that does not fit, and `floor`, `ceil` and `round` choose which way.  `round` takes halves to the even number
* Unary `-`, binary `+`, `-`, `%`, `/` and the comparisons work on different units, first counting both in the largest unit that loses nothing, which is the result's.  A length of time divided by another is a number.  `*` and `/` also take a number of the `Rep`'s type
* An integer and a floating point `Rep` do not mix without `as`, like the numbers themselves

#### Clocks and Time Points
A `std.time.BasicTimePoint( of Clock, D )` is how long, a `D`, it has been since the `Clock`'s epoch:

| Name | Clock | Unit |
|---|---|---|
| `std.time.Instant` | `SteadyClock`, which never goes back.  Its epoch means nothing, so its times are only for comparing with others of the same run | `Duration` |
| `std.time.TimePoint` | `SystemClock`, the date and time in UTC since 1970, without leap seconds.  It can be set, so it can go back | `Duration` |
| `std.time.SysSeconds`, `SysDays` | `SystemClock` | `Seconds`, `Days` |
| `std.time.LocalSeconds`, `LocalDays` | `LocalClock`, for dates and times without a time zone.  It has no time of its own | `Seconds`, `Days` |
| `std.time.UtcSeconds` | `UtcClock`, UTC since 1970 with leap seconds, so that subtracting gives the time that passed | `Seconds` |
| `std.time.TaiSeconds` | `TaiClock`, atomic time since 1958.  It has no leap seconds | `Seconds` |
| `std.time.GpsSeconds` | `GpsClock`, GPS time since 6 January 1980.  It is always 19 seconds behind TAI | `Seconds` |

```basic
var now = std.time.now( std.time.SystemClock )
std.io.println( "{}", now )                              ' 2026-12-23 05:29:29.633150927
std.io.println( "{}", now.floor( std.time.Seconds ) )    ' 2026-12-23 05:29:29
var today = now.floor( std.time.Days )                   ' a SysDays
```

* `std.time.now( )` is the `SteadyClock`'s, and `std.time.now( Clock )` that of any class with a `now( )`
* `t.time_since_epoch( )` is its length of time.  `as`, `cast`, `floor`, `ceil` and `round` change the unit, as for a length of time
* Two times of the same clock can be compared and subtracted, in any units.  Those of different clocks do not mix
* `std.time.HhMmSs( of D )( time )` splits a length of time into `is_negative( )`, `hours( )`, `minutes( )`, `seconds( )`, `subseconds( )`, and `to_duration( )`.  As text it is `12:34:56.789`, with as many decimals as show every `D`

`std.time.clock_cast( t, Clock )` gives the same time of another clock:

```basic
var new_year = std.calendar.YearMonthDay( 2017, 1, 1 ) as std.time.SysDays
var utc = std.time.clock_cast( new_year, std.time.UtcClock )
std.io.println( "{}", utc - std.time.Seconds( 1 ) )                                    ' 2016-12-31 23:59:60
std.io.println( "{:%F %T %Z}", std.time.clock_cast( utc, std.time.TaiClock ) )         ' 2017-01-01 00:00:37 TAI
```

* It is for the `SystemClock`, `UtcClock`, `TaiClock` and `GpsClock`, and any class with a `to_sys( time )` and `from_sys( time )`, or a `to_utc( time )` and `from_utc( time )`.  Others, such as the `SteadyClock`, are a compile error
* The clocks that have a `now( )` name what it gives: `Clock.TimePoint`, and `Clock.Duration` for the difference of two.  `D` is `T.Duration` for a type parameter `T` that is a time
* A class whose clock is always as far from the `SystemClock` needs only a `const epoch`, the time of the `SystemClock` when its own times are 0:
  ```basic
  class MissionClock
    const epoch = std.time.SysDays( std.time.Days( 20000 ) )
  endclass
  ```
* The `SystemClock`, `UtcClock`, `TaiClock` and `GpsClock` have an `epoch` too.  Leap seconds make the distance between them change, so it is not enough to convert with.  TAI's is 1957-12-31 23:59:50, as 1958 began 10 seconds earlier in TAI than in UTC
* The `SystemClock` has no time for a leap second, so one becomes the last time before it
* A time that becomes UTC, TAI or GPS counts at least seconds, so `SysDays` become `UtcSeconds`
* `std.time.leap_seconds( )` returns an array of `std.time.LeapSecond` (`date` and `value`), and `std.time.leap_second_info( utc )` returns a `std.time.LeapSecondInfo` with `is_leap_second` and `elapsed`.  Those known when the compiler was made are built in, and newer ones come from the system's time zone database
* When read, second `60` of a `UtcClock`'s time has to be a real leap second

### Calendar
After `import std.calendar`, dates are made, compared and counted as in C++'s `std::chrono`, which came from Howard Hinnant's [date](https://github.com/HowardHinnant/date) library:

```basic
import std.calendar
import std.time

alias cal = std.calendar

function Main( ) as Int32
	var date = cal.YearMonthDay( 2024, 1, 31 )
	var next_month = date + std.time.Months( 1 )
	std.io.println( "{} {}", next_month.ok( ), next_month )              ' false 2024-02-31 is not a valid date
	std.io.println( "{}", next_month as std.time.SysDays )               ' 2024-03-02
	var last = next_month.year( ) / next_month.month( ) / cal.last
	std.io.println( "{} {}", last, last as std.time.SysDays )            ' 2024/Feb/last 2024-02-29

	var days = date as std.time.SysDays + std.time.Days( 10 )
	std.io.println( "{} {}", cal.YearMonthDay( days ), cal.Weekday( days ) )       ' 2024-02-10 Sat
	std.io.println( "{}", ( cal.Thursday[4] / cal.November / 2024 ) as std.time.SysDays )  ' 2024-11-28
	return 0
endfunction
```

* `Year`, `Month`, `Day` and `Weekday` are made from a number, which `number( )` gives back.  `Year.is_leap( )` tells whether a year is a leap year.  The months and weekdays have names, `cal.January` and `cal.Sunday`.  A `Weekday` is 0 to 6 from Sunday, and `iso_number( )` is 1 to 7 from Monday
* Any numbers make a date.  `ok( )` tells whether it exists, so input is checked with it.  A number that is far out of range is only kept as one that is not valid
* `/` writes a date from a year, a month or a day: `cal.Year( 2024 ) / 2 / 29`, `cal.February / 29 / 2024` and `cal.Day( 29 ) / cal.February / 2024`.  The intermediate and composite types are `LastSpec`, `WeekdayIndexed`, `WeekdayLast`, `MonthDay`, `MonthDayLast`, `MonthWeekday`, `MonthWeekdayLast`, `YearMonth`, `YearMonthDay`, `YearMonthDayLast`, `YearMonthWeekday`, and `YearMonthWeekdayLast`
  * `cal.last` is the last day: `cal.February / cal.last / 2024`
  * `cal.Sunday[2]` is the second Sunday of a month and `cal.Sunday[cal.last]` the last
* A date as a `std.time.SysDays` or `std.time.LocalDays` is a count of days; `YearMonthDay` can be made from either, and `YearMonthWeekday` from `SysDays`.  Days are added to that, not to a date.  A day that its month does not have is counted on from the start of the month, so 2024-02-31 is 2024-03-02.  A year or month that is not valid is a precondition violation
* Adding `std.time.Months` or `Years` to a date changes only its month and year.  A `Month` and a `Weekday` go around: `cal.December + std.time.Months( 1 )` is `cal.January`
* The Gregorian calendar's rules are used for every year from -32767 to 32767

### Patterns for Dates and Times
The patterns of C++'s chrono, `%` and a letter each, write dates and times wherever there is a [format](#formatting), and `std.time.parse` reads them:

```basic
import std.calendar
import std.time

function Main( ) as Int32
	var date = std.calendar.YearMonthDay( 2024, 2, 29 )
	var time = date as std.time.SysDays + std.time.Seconds( 47655 )
	std.io.println( "{:%d %B %Y} [{:>12%a %H:%M}]", date, time )     ' 29 February 2024 [   Thu 13:14]
	std.io.println( "{:%FT%TZ}", time )                              ' 2024-02-29T13:14:15Z
	var text = time.format( "%c" )                                   ' Thu Feb 29 13:14:15 2024

	var result = std.time.parse( "1 Mar 2024, 9:30 pm", "%d %b %Y, %I:%M %p", time )
	std.io.println( "{} {} {}", result.ok( ), result.count( ), time )             ' true 19 2024-03-01 21:30:00
	std.io.println( "{}", std.time.parse( "31 Feb 2024", "%d %b %Y", date ).ok( ) )      ' false
	std.io.println( "{} {}", std.time.parse_iso8601( "2024-02-29T12:34:56+01:00", time ).ok( ), time )   ' true 2024-02-29 11:34:56
	return 0
endfunction
```

| Letters | Shown, and read |
|---|---|
| `%Y` `%y` `%C` | The year, its last two digits, and those before them |
| `%m` `%b` `%B` | The month as `02`, `Feb` and `February`.  `%h` is `%b` |
| `%d` `%e` `%j` | The day of the month as `09` and ` 9`, and of the year as `060`.  Of a length of time, `%j` is its whole days |
| `%a` `%A` `%u` `%w` | The weekday as `Thu` and `Thursday`, 1 to 7 from Monday, and 0 to 6 from Sunday |
| `%G` `%g` `%V` | The year, its last two digits, and the week in ISO 8601 |
| `%U` `%W` | The week of the year, from its first Sunday or Monday |
| `%H` `%I` `%p` | The hour of 24, of 12, and `AM` or `PM` |
| `%M` `%S` | The minutes, and the seconds with as many decimals as show the time's unit |
| `%F` `%T` `%R` | `%Y-%m-%d`, `%H:%M:%S` and `%H:%M` |
| `%D` `%r` `%c` `%x` `%X` | `%m/%d/%y`, `%I:%M:%S %p`, `%a %b %e %T %Y`, `%D` and `%T`.  When written, `%r`, `%c` and `%X` have whole seconds |
| `%z` `%Ez` `%Z` | The offset from UTC as `+0000` and `+00:00`, and the time zone's name.  Those of a `SystemClock`'s time are always UTC, `%Z` is `TAI` or `GPS` for those clocks, and a [zoned time](#time-zones) has its zone's |
| `%Q` `%q` | The count and unit of a length of time.  They are only written |
| `%n` `%t` `%%` | A new line, a tab and a `%`.  When read, `%n` is one whitespace, `%t` is one or none, and a space is any number |

* Names are always in English
* A letter that the value has nothing for, such as `%H` of a date, is a compile error when the format is known then, and otherwise a precondition violation.  So is the name of a month or weekday that is not valid when the program runs
* `t.format( pattern )` gives the text on its own
* `std.time.parse( text, pattern, value mutable, start = 0 ) as std.time.ParseResult` reads into `std.time` types and the `std.calendar` types that patterns populate (`Day`, `Month`, `Year`, `Weekday`, `MonthDay`, `YearMonth`, and `YearMonthDay`).  `text` is a `String`, `Char8[]` or `Byte[]`, so a [slice](#slices) works too.  `value` is only changed when the result's `ok( )` is `true`
  * As with C++'s, text after what the pattern reads is left.  The result's `count( )` is how much was read
  * A date that does not exist, parts that do not agree, such as the wrong weekday, and a time that does not fit the type are not read
  * Numbers can have fewer digits than when written.  A width, as in `%5Y`, is the most to read
  * Decimals that the type cannot hold are left.  Smaller units that it cannot hold, such as the time of day for a `SysDays`, are dropped
  * With `%z`, a `SystemClock`'s time is changed to UTC and a `LocalClock`'s is not.  The result has the `offset( )`, and the `zone( )` that `%Z` read
* `std.time.parse_iso8601( text, value mutable )` reads all of `text` as an ISO 8601 date, or date and time, and is faster
  * Both are with separators, `2024-02-29T12:34:56.789+01:00`, or both without, `20240229T123456Z`.  The seconds, their decimals after a `.` or `,`, and the offset can be left out
  * `24:00` is the end of the day, and second `60` is the start of the next minute, except for a `UtcClock`
  * Dates by week or day of the year, and lengths of time such as `PT1H`, are not read

### Time Zones
After `import std.time_zone`, a time can be shown, or given, as the clocks of a place have it:

```basic
import std.calendar
import std.time
import std.time_zone

alias tz = std.time_zone

function Main( ) as Int32
	var new_york = tz.locate_zone( "America/New_York" )
	var start = std.calendar.YearMonthDay( 2024, 7, 5 ) as std.time.LocalDays + std.time.Hours( 9 )
	var meeting = tz.zoned_time( new_york, start )
	std.io.println( "{}", meeting )                                                ' 2024-07-05 09:00:00 EDT
	std.io.println( "{}", meeting.to_zone( tz.locate_zone( "Asia/Tokyo" ) ) )      ' 2024-07-05 22:00:00 JST
	std.io.println( "{:%F %R %z}", meeting )                                       ' 2024-07-05 09:00 -0400
	std.io.println( "{}", tz.zoned_time( tz.current_zone( ), std.time.now( std.time.SystemClock ) ) )
	return 0
endfunction
```

* `locate_zone( name )` gives a `TimeZone`, or throws an `ErrorType` when there is none of that name.  `current_zone( )` is the one the computer, or the environment variable `TZ`, is set to.  `TimeZone( )` is UTC, which needs no database.  `zone_names( )` has them all, and `database_version( )` says which release they are
* `zoned_time( zone, time )` returns a `BasicZonedTime( of D, Zone )` from a `SystemClock`'s time, or a `LocalClock`'s for what the clocks there show.  The result has a `sys_time( )`, `local_time( )`, `zone( )`, `info( )` and `to_zone( zone )`, compares with `=` and `<>` (as does `TimeZone`), and converts to both kinds of time with `as`
* `zone.to_local( time )` (and free function `std.time_zone.to_local( zone, time )`) converts a `SystemClock` time to a `LocalClock` time.  When clocks go forward some local times never happen, and when they go back some happen twice.  `zoned_time`, `zone.to_sys( time [, choose] )`, and free function `std.time_zone.to_sys( zone, time [, choose] )` throw an `ErrorType` for these, unless there is a `Choose.earliest` or `Choose.latest` argument.  For one that never happens, both give the time of the change
* `zone.info( time )` gives a `ZoneInfo`: the `offset` from UTC, `is_daylight` and `abbreviation`, and that they hold from `first` until just before `last`.  `zone.local_info( time )` (and free function `std.time_zone.local_info( zone, time )`) gives a `LocalInfo` whose `kind` (`LocalKind.once`, `LocalKind.never`, or `LocalKind.twice`) says how a local time occurs, with `ZoneInfo`s `before` and `after`
* `ZonedSeconds` and `ZonedTime` are the types with whole seconds and with nanoseconds.  A coarser time, such as a `SysDays`, becomes seconds
* Any class with a constructor that takes nothing, a `name( ) as String` and an `info( time as std.time.SysSeconds ) as std.time_zone.ZoneInfo` can be used as the zone of a `zoned_time`
* The zones are the system's, so they are updated with it.  Each is read when it is first used, and a program that does not use them has nothing of this in it.  A system without them, such as a small container, needs its package for them, often called `tzdata`

### Tasks
A task is work that another thread does.  After `import std.task`, `std.task.run( work )` starts one and gives a `Task( of T )`, where `T` is what `work` gives.  `std.task.wait( task )` gives the result

```basic
import std.task

function Length( path as String ) as Int64
	return std.io.read_text( path ).size( )
endfunction

function Main( args as String[] ) as Int32
	var lengths as Task( of Int64 )[]
	for i = 1 to args.size( )
		var path = args[i]
		lengths.append( std.task.run( function( ) Length( path ) ) )
	next
	while lengths.size( ) > 0
		std.io.println( std.task.wait( lengths.pop( ) ) )
	wend
	return 0
endfunction
```

* Tasks share nothing.  `work` is a callable with no parameters, and it has its own copies of the variables it captures, or they are moved into it (see [Lambdas](#lambdas)).  Changing a variable in a task does not change it anywhere else; what a task makes is its result.  So there are no data races, and no locks
* What goes in and out of a task must be sendable, which `std.refl.sendable( T )` tells.  That goes for the errors it can throw too.  Anything else is a compile error
* An error that leaves `work` is thrown by `std.task.wait`.  As the compiler does not follow which task is waited for, `std.task.wait` of a `Task( of T )` can throw what any task with a `T` result can
* A `Task` can only be moved, and `std.task.wait` takes it, so waiting for one twice is a compile error
* A `Task` that is destroyed without being waited for is not wanted: if it has not started it never does, and otherwise it is cancelled and waited for.  Its result or error is destroyed.  So no work outlives the scope that started it, also when an error leaves
* `std.task.detach( task )` lets it run on its own instead.  Its result or error is not kept, and it ends when the program does, finished or not
* When `work` has no result, the task is a `Task( of std.task.Done )`
* There are as many threads as the computer can run at once, made when they are needed.  `std.task.wait` runs a task that no thread has started yet itself, so tasks can start and wait for others, to any depth, without running out of threads
* A constant cannot use a task

#### Sendable Classes
The compiler does not send a class with a copy constructor to another thread, as its copies can refer to the same C object.  When the C library allows that object to be used by several threads at once, e.g. with an atomic reference count, `unsafe sendable` on the class says so:

```basic
declare function image_retain lib "image" ( image as Handle ) as Handle

class Image unsafe sendable
	private var h as Handle

	unsafe function Image( other as Image )
		h = image_retain( other.h )
	endfunction
endclass
```

* It is `unsafe` as the compiler cannot check it.  When it is wrong, there is a data race
* It speaks for the class's own `Handle`s only.  Its other members still have to be sendable, so a `Box( of T ) unsafe sendable` is sendable when its `T` is
* A class that can only be moved, such as `std.io.File`, does not need it

#### Cancelling and Time Limits
Work that can be stopped early takes a `std.task.Token`.  It is cancelled when the result is not wanted any more, and the work looks at it where it can stop:

```basic
import std.task
import std.time

function Count( token as std.task.Token ) as Int64
	var n = 0
	while n < 1000000000
		token.check( )     ' throws a std.task.CancelledError when it is cancelled
		n = n + 1
	wend
	return n
endfunction

function Main( ) as Int32
	var count = std.task.timeout( std.task.run( Count ), std.time.milliseconds( 50 ) )
	try
		std.io.println( std.task.wait( count ) )
	catch( e as std.task.TimeoutError )
		std.io.println( e.message( ) )
	endtry
	return 0
endfunction
```

| Function | What it does |
|----------|--------------|
| `std.task.cancel( task )` | Cancels the task's token.  The task can still be waited for, which gives its result, or the `CancelledError` when the work threw it |
| `std.task.wait_for( task, time )` | Waits for at most `time`, and gives a `Boolean`: whether the task is done.  The task goes on either way |
| `std.task.timeout( task, time )` | A `Task` with the same result, but waiting for it throws a `std.task.TimeoutError` if the task is not done `time` after this call |
| `std.task.run( work, token )` | The task's own token is then a child of `token` |
| `token.check( )`, `token.is_cancelled( )` | Throws a `CancelledError`, or gives `true`, when it is cancelled |
| `token.sleep( time )` | Sleeps, but throws a `CancelledError` as soon as it is cancelled |
| `token.cancel( )` | Cancels it and its children |
| `token.child( )`, `token.child( time )` | A new token that is cancelled when `token` is.  With a `time`, it is also cancelled after that |

* Nothing stops work that does not look at its token, such as a C function that waits.  Destroying its `Task` waits until it ends.  A `timeout` gives up on time, and leaves the work to end on its own as if it was detached
* A token is explicit: a task that starts others passes on its token, `std.task.run( work, token )`, to have them cancelled with it.  Destroying their `Task`s, as when an error leaves, cancels them too
* `std.task.Token( )` makes a token of one's own, e.g. to cancel several tasks at once.  Copies are the same token, and it can be sent to other threads
* A time is any [`std.time.BasicDuration( of R, P )`](#units-of-time), such as a `std.time.Duration` (`std.time.milliseconds( 20 )`) or `std.time.Seconds( 1 )`, which needs `import std.time` too

#### Combining Tasks
Each of these takes tasks and gives a new `Task`, so they can be put together in any way, also with `std.task.timeout`:

```basic
import std.task

function Main( args as String[] ) as Int32
	var pages as Task( of String )[]
	for i = 1 to args.size( )
		var path = args[i]
		var text = std.task.run( function( ) std.io.read_text( path ) )
		pages.append( std.task.recover( text, ErrorType, function( e ) "(" + e.message( ) + ")" ) )
	next
	var total = std.task.and_then( std.task.all( pages ), function( texts )
		var size = 0
		foreach text in texts
			size = size + text.size( )
		next
		return size
	endfunction )
	std.io.println( std.task.wait( total ) )
	return 0
endfunction
```

| Function | The new task |
|----------|--------------|
| `std.task.and_then( task, work )` | Calls `work` with the result when `task` is done, and gives what `work` gives.  When `task` throws, `work` is not called and the error is the new task's.  `work` can take a token as a second parameter |
| `std.task.recover( task, E, work )` | The result of `task`, but when it throws an `E`, what `work` gives for the error, which must be the same type.  `work` can take a token as a second parameter |
| `std.task.recover( task, work )` | The same for any error, and `work` takes nothing |
| `std.task.all( tasks )` | The results of an array of tasks, as an array in the same order.  When one throws, the others are cancelled and waited for, and the error is the new task's |
| `std.task.race( tasks )` | The result, or the error, of the first that is done.  The others are cancelled, and end on their own |

* They take the tasks they are given.  Cancelling or dropping the new task cancels those, and `work`.  `std.task.recover( task, work )` does not call `work` when it is the new task that was cancelled
* `work` starts as soon as the task before it is done, whether or not anything waits.  `all` and `race` cancel the other tasks when something waits for the new task, or for one that comes after it
* As many tasks run at once as there are threads, and others have their turn when one is done, waits, or sleeps.  A task that is busy until it is cancelled keeps its thread until then

#### Working on an Array
`std.task.parallel_map( values, work )` calls `work` with each element, using every thread, and gives an array of the results in the same order.  It returns when all are done:

```basic
import std.task

function Length( path as String ) as Int64
	return std.io.read_text( path ).size( )
endfunction

function Main( args as String[] ) as Int32
	foreach length in std.task.parallel_map( args.slice( 1, args.size( ) - 1 ), Length )
		std.io.println( length )
	next
	return 0
endfunction
```

* The array is split into parts, about four for each thread, and a task calls `work` for the elements of a part in order
* `work` can take a token as a second parameter.  The first error cancels the parts that are not done and is thrown when they have ended.  `std.task.parallel_map( values, work, token )` is also cancelled when `token` is, and then throws a `CancelledError`.  A part looks at its token before each element
* Each task has its own copy of `work` and the variables it captures, so they must be copyable, and a large one is copied for each part.  What `work` changes in them is lost
* Elements that own memory are moved to `work` when `values` is not used again, so they need not be copyable
* For little work on each element, such as adding 1, a loop can be faster, as the array is copied to the tasks and the results back
* For in-place parallel writes without copying the array back, `std.task.parallel_for_chunks( target, chunk_size, work [, token] )` runs `work` over disjoint chunks of a 1D `mutable` array `target`, passing `( start_index, MutableView( of T[] ) [, token] )`, and `std.task.parallel_for_rows( target, work [, token] )` runs `work` over disjoint rows of a 2D `mutable` array `target`, passing `( row_index, MutableView( of T[,] ) [, token] )` (see [Views](#views)).  Both require `T` and `work` to be sendable and `work` to be copyable, wait for all tasks to finish, and cancel remaining work on the first error

### Numbers from Text
`std.numeric.from_chars( text, value mutable, start = 0 ) as std.numeric.ParseResult` reads the number that starts at `start`, as C++'s `std::from_chars` does.  The type of `value`, any integer or floating point type, is the type of number that is read

* `text` is one of:
  * a `String`, where `start` and the result's `count` are in `Char`s.  A digit with a combining accent is a `Char` that is not a digit, so it ends the number
  * a `Char8[]`, UTF-8 units
  * a `Byte[]`, read as ASCII text, so that a number in a file or from the network does not have to be made a `String` first
* It reads the longest text that is a number, in decimal, with a `-` when it is negative.  A `+` or a space before the number is not part of it, and neither is a `-` for an unsigned type.  Floats can have an exponent, and be `inf` or `nan`.  The locale is never used
* The result's `count` is how many elements the number has, so `start + count` is where the text goes on.  Compare it with the text's `size( )` to only accept a whole text
* The result's `status` is `ParseResult.parsed`, `ParseResult.not_a_number`, where `count` is 0, or `ParseResult.out_of_range`, for a number that does not fit the type.  `ok( )` is whether it is `parsed`.  Otherwise `value` is not changed.  Nothing is thrown, as text that is not a number is often expected
* A `start` that is negative or past the end is a precondition violation.  At the end there is no number

```basic
function Main( ) as Int32
	var width = 0
	var height = 0.0
	var text = "640x2.5"
	var first = std.numeric.from_chars( text, width )
	var second = std.numeric.from_chars( text, height, first.count + 1 )
	if first.ok( ) and second.ok( ) then
		std.io.println( "{} {}", width, height )     ' 640 2.5
	endif
	return 0
endfunction
```

### Files
Files are written in the prelude on C's `FILE *`, in the namespace `std.io`, e.g. `std.io.read_text( path )`, or `io.read_text( path )` after `alias io = std.io`.  A file is a `std.io.File` object, which closes it when it ends.  It holds a `Handle`, so it can be moved, e.g. returned or passed `mutable`, but not copied

| Function | Description |
|----------|-------------|
| `open_read( path )`, `open_write( path )`, `open_append( path )` | Open a file to read from its start, to write it from empty, or to write at its end.  Writing makes the file if there is none.  `std.io.File( )` makes a closed file, and `unsafe std.io.File( path, mode )` opens with a C `fopen` mode string |
| `f.read_line( )` | The next line, without its `"\n"` or `"\r\n"`.  It is empty at the end, so `f.at_end( )` tells the end from an empty line |
| `f.read_text( )`, `f.read_bytes( )` | The rest of the file |
| `f.read_bytes( count )` | Up to `count` more bytes, fewer at the end |
| `f.write( text )`, `f.write_line( text )`, `f.write_bytes( bytes )` | Write to the file |
| `f.print( value )`, `f.println( value )`, `f.println( )` | Write the text of any value, as `std.io.print` and `std.io.println` do, but to the file |
| `f.print( format, ... )`, `f.println( format, ... )` | Write `std.format( format, ... )` (see [Formatting](#formatting)).  A format known when compiling is checked then |
| `f.flush( )`, `f.close( )`, `f.is_open( )` | Write what is buffered now; close it before it ends |
| `read_text( path )`, `read_bytes( path )` | The whole of a file |
| `write_text( path, text )`, `write_bytes( path, bytes )`, `append_text( path, text )` | Replace or add to the whole of a file |
| `file_exists( path )`, `delete_file( path )` | |

* Text is read as UTF-8.  Units that are not valid UTF-8 become U+FFFD, the replacement character.  Bytes are read and written exactly as they are, so use them when that matters
* Files are opened in binary mode, so no line endings are changed.  `read_line` accepts both `"\n"` and `"\r\n"`; `write_line` writes `"\n"`
* A failure, such as a file that does not exist or a full disk, throws an `ErrorType`.  Its code is C's `errno` and its message says what failed and why, e.g. `Cannot open notes.txt: No such file or directory`.  Closing that fails in a `File`'s destructor stops the program, as a destructor cannot throw; call `close( )` to catch it

```basic
function Main( ) as Int32
  std.io.write_text( "notes.txt", "first\nsecond\n" )
  var f = std.io.open_read( "notes.txt" )
  while not f.at_end( )
    std.io.println( f.read_line( ) )
  wend
  return 0
endfunction
```

#### Mapped Files
`std.io.MappedFile( path )` maps the whole of a file into memory, to read (`std.io.MappedFile( )` makes a closed one).  Its bytes are read where the system has them, instead of being copied into an array first, so it is the quickest way to go through a large file

| Function | Description |
|----------|-------------|
| `f.read( work )` | Calls `work` with the bytes, as a read-only `Byte[]` that is not a copy |
| `f.read_units( work )` | The same, with the bytes as a `Char8[]`.  Nothing checks that they are valid UTF-8 |
| `f.size( )` | How many bytes the file has |
| `f.close( )`, `f.is_open( )` | Give the memory back before `f` ends |

```basic
function Lines( bytes as Byte[] ) as Int64
  var lines = 0
  foreach b in bytes
    if b as UInt8 = 10 then
      lines = lines + 1
    endif
  next
  return lines
endfunction

function Main( ) as Int32
  var f = std.io.MappedFile( "notes.txt" )
  f.read( function( bytes ) std.io.println( "{} lines", Lines( bytes ) ) )
  return 0
endfunction
```

* `work` cannot close or change `f`.  What it keeps of the bytes is a copy, so nothing refers to the memory once it is given back (see [Raw Memory and Views](#raw-memory-and-views))
* As with a `File`, it can be moved but not copied, and closes when it ends.  Reading one that is not open is a precondition violation
* An empty file has no bytes.  What is not a file, such as a directory, a pipe or a device, cannot be mapped
* A failure throws an `ErrorType`, as a `File`'s does, e.g. `Cannot map notes.txt: No such file or directory`
* The file must stay as it is while it is mapped, which nothing can check.  When another program changes it, the bytes change too, and when one makes it shorter, reading past its new end stops the program with a signal rather than an error.  Use `read_bytes` for a file that others write to

#### Standard Output and Error
`std.io.out` and `std.io.error` are standard output and standard error, with the functions of a `File` that write: `write`, `write_line`, `write_bytes`, `print`, `println` and `flush`.  They write directly rather than open a file such as `/dev/stdout`, which some systems do not allow

```basic
function Save( file mutable, name as String )
  file.println( "name = {}", name )
endfunction

function Main( args as String[] ) as Int32
  std.io.out.write_bytes( { 72 as UInt8 as Byte, 105 as UInt8 as Byte, 10 as UInt8 as Byte } )     ' Hi
  std.io.error.println( "{} arguments", args.size( ) )
  var out = std.io.out
  Save( out, "Ann" )            ' name = Ann.  It can be given a File too
  return 0
endfunction
```

* Nothing is kept in a buffer, so what they write is in order with `std.io.print`, and `flush` does nothing.  Many small writes are slower than to a `File`
* A failure, such as a full disk, throws an `ErrorType`, as a `File`'s does.  `std.io.print` and `std.io.println` ignore it
* They are constants of the class `std.io.StandardStream`, which can be copied.  They cannot be closed or read

### unsafe
* A function marked `unsafe` may use unsafe operations: raw memory, foreign (`lib`) calls, and values of unsafe types such as `Handle`
* An `unsafe` function guarantees that its parameters cannot be wrong without an error.  Whatever arguments it is given, it either works correctly, throws, or terminates the program as a precondition violation.  It is therefore safe to call from any code
* Unsafe operations can only be used inside `unsafe` functions.  A function with a parameter or result of an unsafe type can only be called from an `unsafe` function, as its arguments cannot be checked
* `unsafe` is available to any code, not just the prelude, so that uses not yet thought of are possible.  It marks the places where the lifetime guarantees are the programmer's responsibility
* A class that holds a value of an unsafe type, such as a `Handle`, must keep it from safe code by making that member `private`
* A generic function's instance for a `Handle` is `unsafe`, as only code that can use a `Handle` can call it

### Intrinsics
* Primitive operations are bound in the prelude via `declare function name intrinsic "intrinsic_name" ( parameters ) {as Type}`.  `intrinsic` says where the body comes from, like `lib`; it is not a restriction
* An untyped parameter of an intrinsic is generic, as in a `function`
* Intrinsics with no preconditions, such as arithmetic and conversions, can be called from any code.  Intrinsics that can break the lifetime guarantees, such as raw memory, are unsafe operations
* The compiler rejects unknown intrinsic names and signatures that do not match.  The compiler's own intrinsic names are tied to it and are not stable, so only the prelude and standard library (or code compiled with `--allow-reserved`) can declare them; user code uses the prelude's wrappers
* Names starting with `__` are reserved for the prelude, and user code cannot use them.  The prelude's Unicode support uses them for utf8proc's functions, e.g. `__utf8proc_iterate`, so that `String` can be written before FFI exists, as FFI itself needs strings.  They take and give arrays and are bounds checked, so they are safe

#### LLVM intrinsics
A program can declare LLVM's intrinsics, whose names start with `llvm.`: target independent ones such as `llvm.ctpop`, and a CPU's own instructions such as `llvm.x86.avx2.permd`.  See [LLVM's list](https://llvm.org/docs/LangRef.html#intrinsic-functions) and the `Intrinsics*.td` files of each target

* Calling one is an unsafe operation, so it can only be done in an `unsafe` function.  Some read or write memory through a pointer, and a CPU's instruction stops a program run on a CPU without it.  Wrap one in an `unsafe` function to call it from safe code
* The parameters and result are numbers, `Boolean`s, vectors and `Handle`s, which are pointers.  Parameters cannot be `mutable`
* LLVM checks the name and signature, and a mismatch is a compile error showing LLVM's types, e.g. `<8 x i32> (<8 x i32>, <8 x i32>)` for 8 lanes of `Int32`
* An overloaded intrinsic, which exists for many types, takes its types from the declaration: `llvm.ctpop` with a `UInt64` is `llvm.ctpop.i64`.  The name can also be written with LLVM's suffix, which must then match
* The call is made where it is used, not through a function, as some arguments must be constants that LLVM uses when compiling, such as the flag of `llvm.ctlz`.  An argument that is not a constant there is a compile error
* An intrinsic of another CPU, such as an x86 one when compiling for AArch64, is a compile error unless the code calling it is not compiled, e.g. a branch of an `if` on a constant that is not taken
* `std.target.has( "avx2" )` is a constant: whether the CPU being compiled for has a feature, which by default is this machine's CPU (see [Compiling](#compiling)).  The name is LLVM's, as for `-mattr`.  A feature of another target's CPUs, such as `"neon"` when compiling for x86, is `false`, and a name no CPU has is a compile error.  An instruction the CPU being compiled for does not have cannot be compiled, and LLVM's reason is the error

```basic
alias simd = std.simd

declare function PopCount intrinsic "llvm.ctpop" ( value as UInt64 ) as UInt64
declare function Permute intrinsic "llvm.x86.avx2.permd" ( values as simd.Int32x8, order as simd.Int32x8 ) as simd.Int32x8

unsafe function Bits( value as UInt64 ) as UInt64
	return PopCount( value )
endfunction

unsafe function Reversed( values as simd.Int32x8 ) as simd.Int32x8
	if std.target.has( "avx2" ) then
		return Permute( values, simd.Int32x8( 7, 6, 5, 4, 3, 2, 1, 0 ) )
	endif
	return simd.shuffle( values, 7, 6, 5, 4, 3, 2, 1, 0 )
endfunction

function Main( ) as Int32
	std.io.println( Bits( &HFF ) )                                                      ' 8
	std.io.println( Reversed( simd.Int32x8( 0, 1, 2, 3, 4, 5, 6, 7 ) ) )              ' (7, 6, 5, 4, 3, 2, 1, 0)
	return 0
endfunction
```

### Indexing
* Classes support indexing with a get/set pair of operators instead of returning a reference.  These, `operator ()` (see [Callable Objects](#callable-objects)) and `operator as Type` are the only operators declared inside a class

```basic
operator []( index as Int64 ) as Element                ' get
operator []=( index as Int64, value as Element )        ' set
```

* The indices can be of any type and there can be more than one, e.g. `operator []( row as Int64, column as Int64 )` for `grid[1, 2]`.  Both operators can be overloaded.  Their parameters cannot be `mutable`, neither can have a `where` clause, and the set has no result
* Reading `a[i]` calls the get.  Assigning to `a[i]` calls only the set
* Changing `a[i]` in place, e.g. `a[i].x = 5`, `a[i].append( x )` or passing `a[i]` to a `mutable` parameter, calls the get, changes the copy it gives, then calls the set with it at the end of the statement.  The set is the one taking the get's index types and a value of its element type; changing an element of a class that has none is a compile error.  The compiler may avoid the copy
* An element of an element, e.g. `lines[0][1].Move( 1 )`, is written back innermost first
* A class with only the get has read-only elements, such as a range whose elements are computed
* `foreach` elements act like `group[N]`, so they use the same get and set

### Callable Objects
* An object of a class with `operator ()( parameters )` can be called like a function.  It is an ordinary member function, so it can be overloaded, take untyped parameters and packs, and change `self`.  It is declared inside the class and has no precedence
* `f( x )` calls it when `f` is a variable or parameter, `obj.handler( x )` when `handler` is a member variable, and `MakeAdder( 2 )( 40 )` on any other expression
* A name means one thing: a variable cannot share its name with a function it would hide, and a member variable cannot share its name with a member function, so a call is never ambiguous
* A function's name used as a value, e.g. `Apply( Square, 3 )`, is an object of a class with no members whose `operator ()` calls the function.  Its type's name is `function Square`.  The name stands for every overload, and each call chooses one with its arguments, as a call by name does.  Namespaced names and aliases of functions work too
* Callable objects are passed to generic functions like any other value, so each callable type gets its own copy of the function, the call is direct, and it can be inlined.  `std.refl.valid( f( x ) )` asks whether `f` can be called with `x`
* A function with no result can `return` a call that gives no value, so a function can forward to one without knowing whether it has a result
* An object that holds nothing is never passed: a class with no members and no destructor or copy constructor, such as a lambda that captures nothing or a function's name, or a fixed array of one.  As a parameter, `self` or a result it is part of the function's name, e.g. `Apply(function Square,Int64)`, but takes no register; the function has a stand-in for it.  `lib` functions follow C's rules instead

```basic
class Adder
	var amount as Int64

	function Adder( a as Int64 )
		amount = a
	endfunction

	operator ()( value as Int64 ) as Int64
		return value + amount
	endoperator
endclass

class Below
	var limit as Int64

	function Below( l as Int64 )
		limit = l
	endfunction

	operator ()( value as Int64 ) as Boolean
		return value < limit
	endoperator
endclass

function Square( x as Int64 ) as Int64
	return x * x
endfunction

function Apply( f, value )
	return f( value )
endfunction

function CountIf( values, keep )
	var n = 0
	foreach v in values
		if keep( v ) then
			n = n + 1
		endif
	next
	return n
endfunction

function Main( ) as Int32
	var add2 = Adder( 2 )
	std.io.println( add2( 40 ) )                                   ' 42
	std.io.println( CountIf( { 1, 5, 9 }, Below( 6 ) ) )            ' 2
	std.io.println( Apply( Square, 3 ) )                           ' 9
	return 0
endfunction
```

### Lambdas
* `var square = macro( x as Int32 ) x * x` expands the lambda body at every call, including calls in a function you pass it to.  Captures follow the usual lambda rules.  End a multiline macro with `endmacro`
* `function( parameters ) {as Type} expression` is a lambda written on one line, whose result is the expression.  In it, `target = value` assigns, as a statement does, so a comparison is written in brackets: `function( v ) ( v = 3 )`
* When the line ends after the parameters, or after `as Type`, the lambda's body is the lines up to `endfunction`
* A lambda is an object of a class of its own, whose `operator ()` is its function (see [Callable Objects](#callable-objects)).  Untyped parameters make it generic, and packs work.  `unsafe function( … )` is an unsafe lambda.  Its type's name is `lambda at line N`
* A lambda captures the variables of the function it is in that its body names: local variables, parameters, `foreach` elements, `self` and `self`'s members.  It refers to them, so while that function runs, the lambda and the function use the same variable: a change made by either is seen by both
* While a function uses an object, a lambda it was given cannot change that object: neither the one the function is called on, as in `h.each( f )`, nor a `mutable` argument, as in `Update( h, f )` or `a.sort( f )`.  It could free what the function is using, so it is a compile error, even when the function would not mind.  Note what to change, and change it after the call
* A local `const` the body names is not captured, as its value is known when compiling
* A lambda without captures has zero bytes of inline storage. A lambda with captures stores references while it borrows the variables and owns their storage when it keeps them.
* A copy of a lambda has its own copy of each variable, made when it is copied.  A lambda that leaves the function, whether returned or kept by a function it was given to, always has its own variables, so no lambda refers to a function that has ended
* A lambda that is returned, kept in a `var`, or given to a function that keeps it, takes a class or array variable with it when that is a local variable or parameter that nothing else uses from there on.  The variable is moved into the lambda, as it would be into another variable, and is destroyed with it.  That is how a lambda can have an object that cannot be copied, such as a `File`:

```basic
function Logger( path as String )
	var log = std.io.open_write( path )
	return function( text as String ) log.write_line( text )     ' the file is now the lambda's
endfunction
```

* A lambda with an object that cannot be copied can only be moved itself.  When it refers to one that it was not given, because the function or another lambda still uses it, the lambda cannot leave the function, which is a compile error
* In a member function, a lambda can call the class's member functions by name, as the function can: `Total( )` is `self.Total( )`, and captures `self`
* A lambda that changes `self` or a member of `self` cannot be copied or returned, as a copy of it could only read its copies of them
* A lambda that changes a variable counts as changing it wherever it is passed or called, so a read-only argument that is that variable is a copy, as it is when the same variable is also a `mutable` argument
* Otherwise a variable a lambda captures is not moved from, as the lambda refers to it.  A lambda that captures variables cannot be thrown

```basic
function Each( values, f )
	foreach v in values
		f( v )
	next
endfunction

function MakeCounter( )
	var count = 0
	return function( ) as Int64      ' the copy returned has its own count
		count = count + 1
		return count
	endfunction
endfunction

function Main( ) as Int32
	var total = 0
	Each( { 1, 2, 3 }, function( v ) total = total + v )
	std.io.println( total )                                 ' 6
	var limit = 3
	var below = function( v ) v < limit
	limit = 10
	std.io.println( below( 5 ) )                            ' true: it sees limit change
	var counter = MakeCounter( )
	counter( )
	std.io.println( counter( ) )                            ' 2
	return 0
endfunction
```

## Foreign Function Interface
* Only the C calling convention is supported.  C++ is reached via `extern "C"` wrappers
* Foreign functions are declared with `declare function name lib "library" {alias "c_name"} ( parameters ) {as Type}`.  The library is linked at build time
* Foreign code is opaque, so a declaration states what the compiler would otherwise work out:
  * Numeric types up to 64 bits, `Boolean`, `Char8`, `Byte`, and read-only `enum`s are passed by value.  A `CodePoint` cannot be passed or returned, as foreign code could give a number that is not one; use `UInt32`.  Read-only arrays of `enum`s are also allowed
  * Arrays and classes are passed as a read-only pointer.  Text is passed as a `CString` (see [Strings](#strings))
  * `mutable` passes a pointer the foreign code may write through
  * Foreign code must not keep a pointer after the call returns.  The compiler cannot check this
  * A parameter can have a value for calls that leave it out, `name as Type = value`, as a function's can
* Foreign code must not throw or unwind into Basically code, e.g. with a C++ exception or `longjmp`.  Basically errors do not unwind, so every function is `nounwind`, and a foreign exception that reaches Basically code stops the program, as `noexcept` does in C++.  Functions keep unwind tables, for debuggers, profilers and stack traces
* Foreign functions never throw into Basically.  Error codes are turned into `throw` by a wrapper written in Basically.  A C++ exception or crash crossing back is a bug and terminates the program
* Calling a foreign function is an unsafe operation, so it can only be done inside an `unsafe` function (see [unsafe](#unsafe))
* `Handle` is an unsafe, opaque pointer type for foreign objects, such as `sqlite3*` or `FILE*`: a `void*` in C.  It can only be stored, passed, and tested with `is_null( h )`.  A `var` of it starts as null.  A `mutable Handle` parameter is a `void**`, for C functions that give a handle through a parameter
  * Using a `Handle` in any way outside an `unsafe` function is a compile error
  * Wrap it in a `private` member of a class whose `unsafe` methods and destructor use and release it.  The class can then only be moved, so the handle is released once
* Arrays are passed as a pointer to the first element; the length is passed as a separate parameter.  A fixed array is passed as a pointer to its first element too, and C cannot give one as a result.  `values as Int32[] length count` names the parameter that has it, which the compiler then fills in, so callers do not pass it.  It must be an integer that the number of elements fits in.  After a call with a `mutable` `Char8[]`, the 0 that follows its units is put back, as foreign code may have written over it
* A class can only be passed to foreign code when it is declared `layout c`.  Its member variables are then in declaration order, with the padding and alignment of the platform's C compiler
  * Its member variables can only be numeric types up to 64 bits, `Boolean` (a C `bool`), `Char8`, `Byte`, `Handle`, other `layout c` classes, and fixed arrays of them, which are C arrays: `var name as Char8[const 65]` is C's `char name[65]`.  A `String` or an array whose size can change has no C equivalent.  A pointer in a C struct is a `Handle`
  * It can still have member functions, constructors and a destructor.  The layout is only its memory
  * It is passed as a pointer to it: a read-only parameter is a `const T *` and a `mutable` one a `T *`.  An array of them is a pointer to the first of contiguous structs
  * `byvalue` after a read-only parameter's type passes the struct itself, as C's `struct T value` does.  A `lib` function whose result is one gives it by value.  The compiler follows the target's C rules for which registers, or memory, hold it.  They are done for x86-64, other than Windows, and AArch64; on other targets it is a compile error

```basic
class TimeVal layout c
  var seconds as Int64
  var microseconds as Int64
endclass

declare function gettimeofday lib "c" ( time as TimeVal mutable, zone as Handle ) as Int32

class DivResult layout c
  var quotient as Int32
  var remainder as Int32
endclass

declare function div lib "c" ( numerator as Int32, denominator as Int32 ) as DivResult

class Complex layout c
  var real as Float64
  var imaginary as Float64
endclass

declare function cabs lib "m" ( z as Complex byvalue ) as Float64
```

### Unions
`class Name layout union` puts all of a class's member variables at the same place, as a C `union` does.  It is as large as its largest one:
```basic
class Number layout union
	var real as Float32
	var bytes as Byte[const 4]
endclass

unsafe function LastByte( value as Float32 ) as Byte
	var number as Number
	number.real = value
	return number.bytes[3]
endfunction
```

* Assigning to a member is safe.  Anything else is an unsafe operation, as nothing says which member the memory was last used as.  A class that has a union, and knows which it is, can give a program safe functions
* The members can be numeric types up to 64 bits, `Boolean`, `Char8`, `Byte`, `Handle`, `layout c` and `layout union` classes with no destructor or copy constructor, in them or in what they hold, and fixed arrays of them.  They cannot be given values: a union starts as all zeros
* A union with a `Handle` cannot be copied, as with any class that has one.  A union cannot be empty, cannot have an `Invariant`, and cannot be a constant that is worked out while compiling
* It can be used wherever a `layout c` class can, including as a member of one.  One that has a `Float` cannot be passed or given by value yet

### Raw Memory and Views
A class can keep its elements in memory of its own, and let a program read them as an array without copying them:
```basic
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )

class Samples
	private var elements as Handle
	private var count = 0

	unsafe function Samples( )
		elements = calloc( 100, 8 )
	endfunction

	unsafe function ~Samples( )
		free( elements )
	endfunction

	unsafe function append( value as Float64 )
		if count = 100 then
			throw ErrorType( "There is no more room" )
		endif
		std.sys.store( std.sys.offset( elements, count * 8 ), value )
		count = count + 1
	endfunction

	' work is given an array that refers to the elements
	unsafe function read( of F )( work as F )
		work( std.sys.view( Float64, elements, count ) )
	endfunction
endclass

function Main( ) as Int32
	var samples as Samples
	samples.append( 1.5 )
	samples.append( 2.5 )
	samples.read( function( values ) std.io.println( "{} {}", values.size( ), values[1] ) )     ' 2 2.5
	return 0
endfunction
```

* `std.sys.view( T, from, count )` is an array of the `count` `T`s that are at the `Handle` `from`, and `std.sys.view( values, count )` of the first `count` elements of an array or fixed array.  `count` is checked against the size of an array, but nothing checks a `Handle`.  The memory need not be aligned for `T` to read a number with `[]` or to copy the view.  Everywhere else it must be, and the program stops when it is not
* Its elements are not copied when it is an argument of a read-only parameter, the group of a `foreach`, or what a member function or `[]` is used on.  Everywhere else it is copied, e.g. `var kept = std.sys.view( values, 3 )`, a `return` or a member, and so is what is kept of a parameter that was given one.  So a view never outlives the statement it is in
* It can only be read.  Changing it, or a `foreach` element of it, is a compile error
* Making one is an unsafe operation, as the memory must stay as it is while the view is used.  Reading one is not, so a class can give a program safe functions such as `read`.  A lambda that `read` is given cannot change the object, which includes calling a member function that uses `std.sys.store` or `copy_to_handle` on memory of a `Handle` in it, or gives the `Handle` to a C function with no result, such as `free`, also through a variable or another object that was given the `Handle`, or a function that returns it.  C functions with a result are taken to only read it.  In a `foreach`, that means that the loop must not change the size of an array it has a view of
* `std.sys.store( to, value )` writes a numeric value up to 64 bits, `Boolean`, `Char8`, `Byte`, `Handle` or `layout c` object to memory, which need not be aligned, and `copy_to_handle( values, to )` the elements of an array of them, which can overlap.  `std.sys.offset( h, bytes )` is the memory some bytes after `h`, or before it when negative.  `std.sys.handle_of( values )` is where the elements of an array or fixed array are, such as a fixed array in the object, until the array moves, changes size or ends.  It is for reading: `std.sys.handle_to( values )` is for writing, takes a `mutable`, and counts as changing the array and the object it is in.  Storing, copying, and `handle_of`/`handle_to` are unsafe operations

### C Function Pointers
* `cfunction( parameters ) {as Type}` as a parameter's type is a C function pointer, e.g. C's `int (*compare)( void const *, void const * )`.  Its parameters and result can be numeric types up to 64 bits, `Boolean`, `Byte`, `Char8` and `Handle`; its result can also be an `enum`
* The argument is a callable that holds nothing: a function's name, a lambda that captures nothing, or an object of a class with no member variables and an `operator ()`.  The compiler writes a C function for it that calls it, and C is given a pointer to that.  The pointer is valid for as long as the program runs
* A lambda that captures variables, or an object with member variables, is a compile error, as a C function pointer cannot carry them
* A callable that can throw is a compile error, as an error cannot pass through C's functions: it must catch its own errors
* The C function is `unsafe`, as calling C is

```basic
declare function qsort lib "c" ( values as Int32[] mutable, count as UInt64, size as UInt64, compare as cfunction( a as Handle, b as Handle ) as Int32 )

unsafe function At( h as Handle ) as Int32
	var value = Int32[1]
	copy_from_handle( h, 1, value )
	return value[0]
endfunction

unsafe function Main( ) as Int32
	var values = { 5, 3, 8, 1, 2 } as Int32[]
	qsort( values, values.size( ) as UInt64, 4, function( a, b ) At( a ) - At( b ) )
	std.io.println( "{} {}", values[0], values[4] )     ' 1 8
	return 0
endfunction
```

### Pointers
A C pointer is never kept as a pointer on the Basically side.  What it points to is copied in or out during the call, so no Basically value refers to C memory, and foreign code must not keep a pointer it was given:

| C side | Declaration |
|--------|-------------|
| `int *out`, C writes one value | `out as Int32 mutable` |
| `const int *values, size_t count` | `values as Int32[] length count, count as UInt64`, and callers pass only `values` |
| `int *buffer`, C fills it | `buffer as Int32[] mutable`, sized first, e.g. with `resize` |
| `int *` returned, with a count | `as Int32[] length count {free function}` |
| `struct timeval *`, C fills it | `time as TimeVal mutable`, with a `layout c` class |
| Anything else, e.g. a pointer in a struct | `as Handle`, then `copy_from_handle` in an `unsafe` function |

* An array result names the integer parameter that has its number of elements after the call, usually a `mutable` one that C sets.  The elements are copied into a new array.  With `free function`, the C pointer is then given to `function`, a `lib` function that takes one `Handle`, unless it is null.  A negative count, or a null pointer with elements, is a precondition violation
* The elements of an array result, and of `copy_from_handle`, can be numeric types up to 64 bits, `Boolean`, `Char8`, `Byte`, `Handle` or `layout c` classes.  Classes copied from C memory are made without running a constructor
* `copy_from_handle( source as Handle, count as Int64, into as T[] mutable )` replaces the elements of `into` with `count` elements copied from `source`.  Nothing checks that `source` has that many, which is why it takes a `Handle`

```basic
declare function get_values lib "x" ( count as UInt64 mutable ) as Int32[] length count free free
declare function free lib "c" ( memory as Handle )
```

### Strings
On the Basically side the value is always a `String`.  The declaration describes the C side and the compiler converts:

| C side | Behaviour |
|--------|-----------|
| `CString` parameter | A pointer to the `String`'s own UTF-8 units is passed, which are always followed by a 0.  Nothing is copied.  Text that holds a U+0000 would end early in C, so it is a precondition violation |
| `CString` return | Copied into a `String` immediately, so borrowed returns, such as `sqlite3_errmsg`, are safe.  A null pointer is no text |
| `CString free function` return | Copied into a `String`, then `function` is called to free the C copy, unless it is null |
| `CString length param` | Pointer and length; the compiler fills in the length parameter, which callers do not pass |
| `CString mutable capacity param` | New units of the capacity, all 0, for C to write into.  The text ends at the first 0, or at the capacity, and replaces the `String` |

* Text from C that is not valid UTF-8 has U+FFFD, the replacement character, in place of each unit that is not part of valid UTF-8, as command line parameters do
* `wchar_t` text, UTF-16 on Windows and UTF-32 elsewhere, is planned as conversion functions between a `String` and a `UInt16[]` or `UInt32[]`, rather than a type in declarations

```basic
declare function sqlite3_open lib "sqlite3" ( filename as CString, db as Handle mutable ) as Int32
declare function sqlite3_errmsg lib "sqlite3" ( db as Handle ) as CString
declare function sqlite3_free lib "sqlite3" ( text as Handle )
declare function sqlite3_expanded_sql lib "sqlite3" ( stmt as Handle ) as CString free sqlite3_free
declare function gethostname lib "c" ( name as CString mutable capacity size, size as UInt64 ) as Int32
declare function write lib "c" ( fd as Int32, text as CString length count, count as UInt64 ) as Int64
```

```basic
declare function puts lib "c" ( text as CString ) as Int32

unsafe function PutLine( text as String )
  puts( text )
endfunction
```

* The compiler links an executable with the libraries a program uses (see [Compiling](#compiling)).  Its IR and object files also name them, in LLVM's `llvm.dependent-libraries`, which `lld` links by itself.  Other linkers need them on the command line

### System Calls
* `std.sys.syscall( number, a1, …, a6 )` calls the operating system directly, without C.  The arguments a system call does not take can be left out.  It gives what the system call gives: on Linux, a negative errno for an error
* System call numbers differ by operating system and CPU.  Linux on x86-64, AArch64 and RISC-V 64 has it.  On other targets a program that uses it does not compile; one that does not is unaffected
* Calling it is an unsafe operation, as is `std.sys.address( values )`, which gives the address of an array's elements as an `Int64`, for a system call to read or write.  The array owns its elements first, so that they can be written to.  The address is valid until the array changes size or ends
* `std.sys.address( h )` gives the address a `Handle` holds, and `std.sys.to_handle( address )` a `Handle` holding an address, such as memory from `mmap`
```basic
unsafe function Main( ) as Int32
  var text = "Hello from the kernel\n".code_units( )
  ' write( 1, text, size ), which is system call 1 on x86-64 Linux
  std.sys.syscall( 1, 1, std.sys.address( text ), text.size( ) )
  return 0
endfunction
```

### Assembly
* `asm "template" {outputs( variable = "constraint", ... )} {inputs( "constraint" = expression, ... )} {clobbers( "name", ... )}` runs assembly in place
* It is an unsafe operation, so it can only be used in an `unsafe` function.  The compiler always treats it as having effects, and as reading and writing any memory
* The template is LLVM's: `$0`, `$1` and so on are the operands, outputs first, and `$$` is a `$`.  `\n` and `\t` separate instructions.  x86 uses AT&T syntax
* The constraints are LLVM's, as for clang: `"=r"` an output in any register, `"r"` an input in one, `"={eax}"` a named register, `"=&r"` an output written before the inputs are read, and `"0"` an input in the register of output 0.  Clobbers name registers the assembly changes, and `"cc"` the flags
* Operands are numeric types up to 64 bits, `Boolean`, `Char8`, `Byte` and `Handle`.  Outputs are variables.  A `Boolean` is a byte to the assembly
* The assembly differs by target, so each target's goes in its own branch of an `if` on `std.target.arch`.  Only the branch taken is compiled, even without optimizing, so the others do not need to assemble for the target
```basic
unsafe function Ticks( ) as UInt64
  if std.target.arch = "x86_64" then
    var low = 0 as UInt32
    var high = 0 as UInt32
    asm "rdtsc" outputs( low = "={eax}", high = "={edx}" )
    return ( high as UInt64 << 32 ) | low as UInt64
  elseif std.target.arch = "aarch64" then
    var ticks = 0 as UInt64
    asm "mrs $0, cntvct_el0" outputs( ticks = "=r" )
    return ticks
  endif
  return 0
endfunction
```

### Reflection and FFI
* `layout c` and `layout union` classes written in Basically work with reflection queries the same as other classes
* Planned: reading C headers directly via clang to generate `declare`s and matching `layout c` classes, and generating conversions between Basically classes and C structs from their members

### Later
* C callbacks that carry state: a lambda that captures variables as a C function pointer, through a thunk made when the program runs, or through a `void *` user data parameter
* Exporting Basically functions to C, which will need explicit parameter rules
* Loading shared libraries at runtime
