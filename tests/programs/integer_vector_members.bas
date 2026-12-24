' EXPECT: exit 0
' OUTPUT: 0 0
' OUTPUT: 0 0
' OUTPUT: (-4, 3, 4, -1073741824) (1, 1, 2, 3)
' OUTPUT: (1, 8, -27, 64) (7, 7, 8, 2147483647)
' OUTPUT: (4294967289, 7, 8, 2147483649) (14, 0, 1, 2147483654)
' OUTPUT: (0, 63) (-9223372036854775808, 1) (9223372036854775808, 1)
' OUTPUT: (-7, 7, 8, -128) (249, 7, 8, 1) (-7, 7, 8, -2147483647)
' OUTPUT: (0, 255, 8, 0) true false
' Every lane of the member functions of vectors of integers gives what the
' number in it does, for every number of 8 bits, or every pair of them
alias simd = std.simd

function Differ( lanes, lane as Int64, number ) as Int64
	if lanes[lane] as Int64 = number as Int64 then
		return 0
	endif
	return 1
endfunction

function DifferMask( lanes, lane as Int64, test as Boolean ) as Int64
	if lanes[lane] = test then
		return 0
	endif
	return 1
endfunction

function One( v ) as Int64
	var wrong = 0
	var r0 = v.reverse_bits( )
	var r1 = v.swap_bytes( )
	var r2 = v.count_ones( )
	var r3 = v.count_zeros( )
	var r4 = v.count_leading_ones( )
	var r5 = v.count_leading_zeros( )
	var r6 = v.count_trailing_ones( )
	var r7 = v.count_trailing_zeros( )
	for lane = 0 to 16
		var n = v[lane]
		wrong = wrong + Differ( r0, lane, n.reverse_bits( ) )
		wrong = wrong + Differ( r1, lane, n.swap_bytes( ) )
		wrong = wrong + Differ( r2, lane, n.count_ones( ) )
		wrong = wrong + Differ( r3, lane, n.count_zeros( ) )
		wrong = wrong + Differ( r4, lane, n.count_leading_ones( ) )
		wrong = wrong + Differ( r5, lane, n.count_leading_zeros( ) )
		wrong = wrong + Differ( r6, lane, n.count_trailing_ones( ) )
		wrong = wrong + Differ( r7, lane, n.count_trailing_zeros( ) )
	next
	return wrong
endfunction

function Moved( v, count as Int64 ) as Int64
	var wrong = 0
	var r0 = v.rotate_left( count )
	var r1 = v.rotate_right( count )
	var r2 = v.shl_wrapped( count )
	var r3 = v.shr_wrapped( count )
	var r4 = v.pow_wrapped( count )
	var r5 = v.pow_saturated( count )
	for lane = 0 to 16
		var n = v[lane]
		wrong = wrong + Differ( r0, lane, n.rotate_left( count ) )
		wrong = wrong + Differ( r1, lane, n.rotate_right( count ) )
		wrong = wrong + Differ( r2, lane, n.shl_wrapped( count ) )
		wrong = wrong + Differ( r3, lane, n.shr_wrapped( count ) )
		wrong = wrong + Differ( r4, lane, n.pow_wrapped( count ) )
		wrong = wrong + Differ( r5, lane, n.pow_saturated( count ) )
	next
	return wrong
endfunction

function Two( v, w ) as Int64
	var wrong = 0
	var r0 = v.abs_diff( w )
	var r1 = v.rotate_left( w )
	var r2 = v.rotate_right( w )
	var r3 = v.shl_wrapped( w )
	var r4 = v.shr_wrapped( w )
	for lane = 0 to 16
		var n = v[lane]
		var m = w[lane]
		wrong = wrong + Differ( r0, lane, n.abs_diff( m ) )
		wrong = wrong + Differ( r1, lane, n.rotate_left( m ) )
		wrong = wrong + Differ( r2, lane, n.rotate_right( m ) )
		wrong = wrong + Differ( r3, lane, n.shl_wrapped( m ) )
		wrong = wrong + Differ( r4, lane, n.shr_wrapped( m ) )
	next
	return wrong
endfunction

function Divided( v, w ) as Int64
	var wrong = 0
	var r0 = v.div_euclid_wrapped( w )
	var r1 = v.div_euclid_saturated( w )
	var r2 = v.rem_euclid_wrapped( w )
	var r3 = v.rem_euclid_saturated( w )
	for lane = 0 to 16
		var n = v[lane]
		var m = w[lane]
		wrong = wrong + Differ( r0, lane, n.div_euclid_wrapped( m ) )
		wrong = wrong + Differ( r1, lane, n.div_euclid_saturated( m ) )
		wrong = wrong + Differ( r2, lane, n.rem_euclid_wrapped( m ) )
		wrong = wrong + Differ( r3, lane, n.rem_euclid_saturated( m ) )
	next
	return wrong
endfunction

function Signed( v ) as Int64
	var wrong = 0
	var r0 = v.abs_wrapped( )
	var r1 = v.abs_saturated( )
	var r2 = v.unsigned_abs( )
	var r3 = v.signum( )
	var r4 = v.as_unsigned( )
	var r5 = v.is_positive( )
	var r6 = v.is_negative( )
	for lane = 0 to 16
		var n = v[lane]
		wrong = wrong + Differ( r0, lane, n.abs_wrapped( ) )
		wrong = wrong + Differ( r1, lane, n.abs_saturated( ) )
		wrong = wrong + Differ( r2, lane, n.unsigned_abs( ) )
		wrong = wrong + Differ( r3, lane, n.signum( ) )
		wrong = wrong + Differ( r4, lane, n.as_unsigned( ) )
		wrong = wrong + DifferMask( r5, lane, n.is_positive( ) )
		wrong = wrong + DifferMask( r6, lane, n.is_negative( ) )
	next
	return wrong
endfunction

function Unsigned( v ) as Int64
	var wrong = 0
	var r0 = v.as_signed( )
	var r1 = v.next_power_of_two( )
	var r2 = v.is_power_of_two( )
	for lane = 0 to 16
		var n = v[lane]
		wrong = wrong + Differ( r0, lane, n.as_signed( ) )
		wrong = wrong + Differ( r1, lane, n.next_power_of_two( ) )
		wrong = wrong + DifferMask( r2, lane, n.is_power_of_two( ) )
	next
	return wrong
endfunction

' The 16 numbers from first on
function From( V as Type const, first as Int64 ) as V
	var v as V
	alias Lane = std.refl.typeof( v[0] )
	for lane = 0 to 16
		v[lane] = Lane.from_wrapped( first + lane )
	next
	return v
endfunction

function Same( V as Type const ) as Int64
	var wrong = 0
	for first = 0 to 256 step 16
		var v = From( V, first )
		wrong = wrong + One( v )
		for count = 0 to 20
			wrong = wrong + Moved( v, count )
		next
		for other = 0 to 256
			var w = From( V, 0 )
			w = V( w[0] )
			w = w.add_wrapped( V( From( V, other )[0] ) )
			wrong = wrong + Two( v, w )
			if other <> 0 then
				wrong = wrong + Divided( v, w )
			endif
		next
	next
	return wrong
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", Same( simd.Int8x16 ), Same( simd.UInt8x16 ) )
	var wrong = 0
	for first = 0 to 256 step 16
		wrong = wrong + Signed( From( simd.Int8x16, first ) )
	next
	var wrong_unsigned = 0
	for first = 0 to 128 step 16
		wrong_unsigned = wrong_unsigned + Unsigned( From( simd.UInt8x16, first ) )
	next
	std.io.println( "{} {}", wrong, wrong_unsigned )
	var v = simd.Int32x4( -7, 7, 8, -2147483647 )
	std.io.println( "{} {}", v.div_euclid( 2 ), v.rem_euclid( simd.Int32x4( 2, -2, 3, 5 ) ) )
	std.io.println( "{} {}", simd.Int32x4( 1, 2, -3, 4 ).pow( 3 ), v.abs( ) )
	std.io.println( "{} {}", v.as_unsigned( ), v.abs_diff( 7 ) )
	var wide = simd.Int64x2( Int64.Max, 1 )
	_ = wide
	std.io.println( "{} {} {}", simd.UInt64x2( 1, 1 ).shl_wrapped( simd.UInt64x2( 0, 63 ) ).ilog2( ), simd.Int64x2( 1, 2 ).rotate_left( 63 ), simd.UInt64x2( 1, 2 ).rotate_right( 1 ) )
	std.io.println( "{} {} {}", simd.Int8x4.from_saturated( v ), simd.UInt8x4.from_wrapped( v ), simd.Int64x4.from_checked( v ) )
	std.io.println( "{} {} {}", simd.UInt8x4.from_saturated( simd.Int64x4( -5, 256, 8, Int64.Min ) ), std.refl.hasmember( v, "pow" ), std.refl.hasmember( v, "try_pow" ) )
	return 0
endfunction
