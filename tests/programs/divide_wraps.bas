' EXPECT: exit 0
' FLAGS: -fwrapv
' OUTPUT: -128 0
' OUTPUT: -32768 0
' OUTPUT: -2147483648 0
' OUTPUT: -9223372036854775808 0
' OUTPUT: -170141183460469231731687303715884105728 0
' OUTPUT: -2147483648 0
' OUTPUT: -7 0 -3 1
' OUTPUT: (-2147483648, -7, -3, 4) (0, 0, 1, 0)
' The lowest value of a signed type has no positive one, so dividing it by -1
' wraps to itself with -fwrapv, as negating it does, and leaves no remainder
alias simd = std.simd

const low = Int32( -2147483648 )
const divided = low.div_wrapped( -1 )
const remainder = low.rem_wrapped( -1 )

function Show( value, by )
	std.io.println( "{} {}", value / by, value % by )
endfunction

function Main( ) as Int32
	Show( Int8( -128 ), Int8( -1 ) )
	Show( Int16( -32768 ), Int16( -1 ) )
	Show( low, Int32( -1 ) )
	Show( -9223372036854775808, -1 )
	Show( ( 1 as Int128 ) << 127, -1 as Int128 )
	std.io.println( "{} {}", divided, remainder )
	var seven = 7
	var by = -1
	std.io.println( "{} {} {} {}", seven / by, seven % by, seven / ( by * 2 ), seven % ( by * 2 ) )
	var values = simd.Int32x4( low, Int32( 7 ), Int32( 7 ), Int32( 8 ) )
	var divisors = simd.Int32x4( Int32( -1 ), Int32( -1 ), Int32( -2 ), Int32( 2 ) )
	std.io.println( "{} {}", values / divisors, values % divisors )
	return 0
endfunction
