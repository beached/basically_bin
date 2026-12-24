' EXPECT: exit 0
' OUTPUT: 0
' OUTPUT: 0
' OUTPUT: 0
' OUTPUT: -170141183460469231731687303715884105728 170141183460469231731687303715884105727 true false
' OUTPUT: 0 340282366920938463463374607431768211455 true false
' OUTPUT: 1 170141183460469231731687303715884105727 true false
' OUTPUT: 7 nothing nothing nothing 0
' OUTPUT: (-2147483648, 2) (2147483647, 2) (-1, -10)
' OUTPUT: 44 200 true
' The member functions of integers say what they do when a result does not fit,
' so they do the same however the program is compiled
alias simd = std.simd

' Whether each way to do an operation gives what it should, from the exact
' result in a type it fits in
function Wrong( exact, wrapped, saturated, overflowing, tried ) as Boolean
	alias Kind = std.refl.typeof( wrapped )
	alias Wide = std.refl.typeof( exact )
	var fits = exact >= Kind.Min as Wide and exact <= Kind.Max as Wide
	var nearest = Kind.Max
	if exact < 0 as Wide then
		nearest = Kind.Min
	endif
	if fits then
		nearest = exact as Kind
	endif
	if overflowing.value <> wrapped or overflowing.overflowed = fits or saturated <> nearest or tried.has_value( ) <> fits then
		return true
	endif
	' The same modulo 2 ** bits
	const count = ( 1 as Wide ) << std.refl.bits( Kind )
	return ( exact - wrapped as Wide ) % count <> 0 as Wide
endfunction

function WrongPair( a, b, zero ) as Int64
	alias Kind = std.refl.typeof( a )
	alias Wide = std.refl.typeof( zero )
	var x = a as Wide
	var y = b as Wide
	var wrong = 0
	if Wrong( x + y, a.add_wrapped( b ), a.add_saturated( b ), a.add_overflowing( b ), a.try_add( b ) ) then
		wrong = wrong + 1
	endif
	if Wrong( x - y, a.sub_wrapped( b ), a.sub_saturated( b ), a.sub_overflowing( b ), a.try_sub( b ) ) then
		wrong = wrong + 1
	endif
	if Wrong( x * y, a.mul_wrapped( b ), a.mul_saturated( b ), a.mul_overflowing( b ), a.try_mul( b ) ) then
		wrong = wrong + 1
	endif
	if b = 0 as Kind then
		if a.try_div( b ).has_value( ) or a.try_rem( b ).has_value( ) then
			wrong = wrong + 1
		endif
		return wrong
	endif
	if Wrong( x / y, a.div_wrapped( b ), a.div_saturated( b ), a.div_overflowing( b ), a.try_div( b ) ) then
		wrong = wrong + 1
	endif
	' A remainder always fits, but is counted as not fitting when the division
	' does not
	var rest = ( x % y ) as Kind
	var overflowing = a.rem_overflowing( b )
	if a.rem_wrapped( b ) <> rest or a.rem_saturated( b ) <> rest or overflowing.value <> rest or overflowing.overflowed <> a.div_overflowing( b ).overflowed then
		wrong = wrong + 1
	endif
	return wrong
endfunction

' Every pair of numbers of 8 bits
function WrongPairs( T as Type const ) as Int64
	var wrong = 0
	for a = T.Min as Int64 to T.Max as Int64 + 1
		for b = T.Min as Int64 to T.Max as Int64 + 1
			wrong = wrong + WrongPair( a as T, b as T, 0 as Int32 )
		next
	next
	return wrong
endfunction

' Pairs of the numbers near where something changes
function WrongEdges( T as Type const ) as Int64
	const half = ( 1 as T ) << ( std.refl.bits( T ) / 2 )
	var edges as T[]
	foreach place in { T.Min, 0 as T, half / 2 as T, half, T.Max / 2 as T, T.Max }
		foreach change in { 0 as T, 1 as T, 2 as T }
			edges.append( place.add_wrapped( change ) )
			edges.append( place.sub_wrapped( change ) )
		next
	next
	var wrong = 0
	foreach a in edges
		foreach b in edges
			wrong = wrong + WrongPair( a, b, 0 as Int128 )
		next
	next
	return wrong
endfunction

function Main( ) as Int32
	std.io.println( "{}", WrongPairs( Int8 ) + WrongPairs( UInt8 ) )
	std.io.println( "{}", WrongEdges( Int16 ) + WrongEdges( Int32 ) + WrongEdges( Int64 ) )
	std.io.println( "{}", WrongEdges( UInt16 ) + WrongEdges( UInt32 ) )
	var big = Int128.Max
	std.io.println( "{} {} {} {}", big.add_wrapped( 1 ), big.add_saturated( 1 ), big.add_overflowing( 1 ).overflowed, big.try_add( 1 ).has_value( ) )
	var biggest = UInt128.Max
	std.io.println( "{} {} {} {}", biggest.add_wrapped( 1 ), biggest.add_saturated( 1 ), biggest.add_overflowing( 1 ).overflowed, biggest.try_add( 1 ).has_value( ) )
	std.io.println( "{} {} {} {}", big.mul_wrapped( big ), big.mul_saturated( big ), big.mul_overflowing( 2 ).overflowed, big.try_mul( 2 ).has_value( ) )
	var low = Int32.Min
	std.io.println( "{} {} {} {} {}", Int32( 3 ).try_add( 4 ), low.try_negate( ), low.try_div( -1 ), low.try_rem( 0 ), low.add_checked( Int32.Max ) + Int32( 1 ) )
	var values = simd.Int32x2( Int32.Max, Int32( 1 ) )
	std.io.println( "{} {} {}", values.add_wrapped( 1 ), values.add_saturated( 1 ), simd.Int32x2( Int32( 1 ), Int32( 10 ) ).negate_checked( ) )
	const wrapped = UInt8( 200 ).add_wrapped( 100 )
	const lowest = Int8.Min.negate_overflowing( )
	std.io.println( "{} {} {}", wrapped, UInt8( 100 ).add_checked( 100 ), lowest.overflowed )
	return 0
endfunction
