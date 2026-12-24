' EXPECT: exit 0
' OUTPUT: 0 0 5 -5 -42
' OUTPUT: 170141183460469231731687303715884105727
' OUTPUT: -170141183460469231731687303715884105728
' OUTPUT: 340282366920938463463374607431768211455
' OUTPUT: 9999999999999999999 10000000000000000000 10000000000000000001 -10000000000000000000
' OUTPUT: 18446744073709551615 18446744073709551616
' OUTPUT: 100000000000000000000000000000000000000 99999999999999999999999999999999999999
' OUTPUT: ffffffffffffffffffffffffffffffff 0X7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF -80000000000000000000000000000000 1010
' OUTPUT: [      1267650600228229401496703205376] [+7] [-0007] [7   ]
' OUTPUT: {1, -2} known 170141183460469231731687303715884105727
' OUTPUT: 7 7 7
' OUTPUT: 31536000000000000000000[1/1000000000000]s
' Int128 and UInt128 as text
import std.time

function Power( base as UInt128, n as Int64 ) as UInt128
	var result = 1 as UInt128
	for i = 0 to n
		result = result * base
	next
	return result
endfunction

function Highest( ) as Int128
	return ( Power( 2, 127 ) - ( 1 as UInt128 ) ) as Int128
endfunction

const highest = Highest( )
const known = Highest( ) as String

function Main( ) as Int32
	var one = 1 as UInt128
	std.io.println( "{} {} {} {} {}", 0 as Int128, 0 as UInt128, 5 as UInt128, -5 as Int128, -42 as Int128 )
	std.io.println( highest as String )
	var lowest = -highest - ( 1 as Int128 )
	std.io.println( "{}", lowest )
	var all = Power( 2, 127 ) - one + Power( 2, 127 )
	std.io.println( all )
	' Where the digits are split
	var split = Power( 10, 19 )
	std.io.println( "{} {} {} {}", split - one, split, split + one, -( split as Int128 ) )
	std.io.println( "{} {}", Power( 2, 64 ) - one, Power( 2, 64 ) )
	std.io.println( "{} {}", Power( 10, 38 ), Power( 10, 38 ) - one )
	std.io.println( "{:x} {:#X} {:x} {:b}", all, highest, lowest, 10 as UInt128 )
	std.io.println( "[{:37}] [{:+}] [{:05}] [{:<4}]", Power( 2, 100 ), 7 as Int128, -7 as Int128, 7 as UInt128 )
	var some = { 1 as Int128, -2 as Int128 }
	std.io.println( "{} known {}", some, known )
	' The smaller integers still use Int64's
	std.io.println( "{} {} {}", 7 as Int8 as String, 7 as UInt32 as String, 7 as UInt64 as String )
	std.io.println( "{}", std.time.Seconds( 31536000000 ).cast( std.time.BasicDuration( of Int128, std.Ratio( of 1, 1000000000000 ) ) ) )
	return 0
endfunction
