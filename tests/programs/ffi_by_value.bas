' EXPECT: exit 0
' OUTPUT: 3 1 -3 -1
' OUTPUT: 5.0 1.0 -2.0
' OUTPUT: 5.0 1.0 -2.0
' OUTPUT: 7 14 21 3.5 49
' OUTPUT: 4 4.5 12.0 20.5
' OUTPUT: 250 251 252 2525352
' OUTPUT: 1.5 3.0 4.5 18.0
' LAYOUT C classes passed and given by value, as C structs, in each way the C
' rules have: in integer registers, in float registers, both, and in memory
class DivResult layout c
	var quotient as Int32
	var remainder as Int32
endclass

class LongDivResult layout c
	var quotient as Int64
	var remainder as Int64
endclass

class Complex layout c
	var real as Float64
	var imaginary as Float64
endclass

class Complex32 layout c
	var real as Float32
	var imaginary as Float32
endclass

class Big layout c
	var a as Int64
	var b as Int64
	var c as Int64
	var d as Float64
endclass

class Mixed layout c
	var i as Int32
	var f as Float32
	var d as Float64
endclass

class Small3 layout c
	var a as UInt8
	var b as UInt8
	var c as UInt8
endclass

class Floats3 layout c
	var a as Float32
	var b as Float32
	var c as Float32
endclass

declare function div lib "c" ( numerator as Int32, denominator as Int32 ) as DivResult
declare function ldiv lib "c" ( numerator as Int64, denominator as Int64 ) as LongDivResult
declare function cabs lib "m" ( z as Complex byvalue ) as Float64
declare function conj lib "m" ( z as Complex byvalue ) as Complex
declare function cabsf lib "m" ( z as Complex32 byvalue ) as Float32
declare function conjf lib "m" ( z as Complex32 byvalue ) as Complex32
declare function make_big lib "basically_test_abi" ( a as Int64 ) as Big
declare function sum_big lib "basically_test_abi" ( value as Big byvalue ) as Int64
declare function make_mixed lib "basically_test_abi" ( i as Int32 ) as Mixed
declare function sum_mixed lib "basically_test_abi" ( value as Mixed byvalue ) as Float64
declare function make_small3 lib "basically_test_abi" ( a as UInt8 ) as Small3
declare function sum_small3 lib "basically_test_abi" ( value as Small3 byvalue ) as Int32
declare function make_floats3 lib "basically_test_abi" ( a as Float32 ) as Floats3
declare function sum_floats3 lib "basically_test_abi" ( value as Floats3 byvalue, scale as Int32 ) as Float32

unsafe function Main( ) as Int32
	var d = div( 7, 2 )
	var l = ldiv( -7, 2 )
	std.io.println( "{} {} {} {}", d.quotient, d.remainder, l.quotient, l.remainder )
	var z as Complex
	z.real = 3.0
	z.imaginary = 4.0
	var w = z
	w.real = 1.0
	w.imaginary = 2.0
	var c = conj( w )
	std.io.println( "{} {} {}", cabs( z ), c.real, c.imaginary )
	var z32 as Complex32
	z32.real = 3.0
	z32.imaginary = 4.0
	var w32 as Complex32
	w32.real = 1.0
	w32.imaginary = 2.0
	var c32 = conjf( w32 )
	std.io.println( "{} {} {}", cabsf( z32 ), c32.real, c32.imaginary )
	var big = make_big( 7 )
	std.io.println( "{} {} {} {} {}", big.a, big.b, big.c, big.d, sum_big( big ) )
	var mixed = make_mixed( 4 )
	std.io.println( "{} {} {} {}", mixed.i, mixed.f, mixed.d, sum_mixed( mixed ) )
	var small = make_small3( 250 )
	std.io.println( "{} {} {} {}", small.a, small.b, small.c, sum_small3( small ) )
	var floats = make_floats3( 1.5 )
	std.io.println( "{} {} {} {}", floats.a, floats.b, floats.c, sum_floats3( floats, 2 ) )
	return 0
endfunction
