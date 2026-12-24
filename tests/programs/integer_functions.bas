' EXPECT: exit 0
' OUTPUT: 0 0
' OUTPUT: 0 0
' OUTPUT: -4 1 4 1
' OUTPUT: 1024 -343 2147483647 nothing nothing 1
' OUTPUT: 170141183460469231731687303715884105728 340282366920938463463374607431768211455 64 -1
' OUTPUT: 78563412 1e6a2c48 34120000 1
' OUTPUT: 4 true false true false false
' OUTPUT: 128 nothing 0 1 1
' OUTPUT: 5 24 true
' Every member function of the integers that is not add, sub, mul, div, rem or
' negate, for every number of 8 bits, against what it is defined as

' Whether each way to do an operation gives what it should, from the exact
' result
function Wrong( exact as Int64, wrapped, saturated, overflowing, tried ) as Int64
	alias Kind = std.refl.typeof( wrapped )
	var fits = exact >= Kind.Min as Int64 and exact <= Kind.Max as Int64
	if wrapped <> Kind.from_wrapped( exact ) or saturated <> Kind.from_saturated( exact ) or overflowing.value <> wrapped or overflowing.overflowed = fits or tried.has_value( ) <> fits then
		return 1
	endif
	return 0
endfunction

' The bit at a place, as 0 or 1
function Bit( bits as Int64, place as Int64 ) as Int64
	return ( bits >> place ) & 1
endfunction

function WrongBits( T as Type const ) as Int64
	var wrong = 0
	for number = T.Min as Int64 to T.Max as Int64 + 1
		var n = number as T
		var bits = number & 255
		var ones = 0
		var reversed = 0
		var leading_zeros = 0
		var leading_ones = 0
		for place = 0 to 8
			ones = ones + Bit( bits, place )
			reversed = reversed * 2 + Bit( bits, place )
			if ( bits >> ( 7 - place ) ) = 0 then
				leading_zeros = leading_zeros + 1
			endif
			if ( ( 255 - bits ) >> ( 7 - place ) ) = 0 then
				leading_ones = leading_ones + 1
			endif
		next
		var back = n.reverse_bits( )
		if n.count_ones( ) <> ones or n.count_zeros( ) <> 8 - ones or back <> T.from_wrapped( reversed ) or n.swap_bytes( ) <> n then
			wrong = wrong + 1
		endif
		if n.count_leading_zeros( ) <> leading_zeros or n.count_leading_ones( ) <> leading_ones or back.count_trailing_zeros( ) <> leading_zeros or back.count_trailing_ones( ) <> leading_ones then
			wrong = wrong + 1
		endif
		for count = -9 to 18
			var by = ( ( count % 8 ) + 8 ) % 8
			var left = T.from_wrapped( ( bits << by ) | ( bits >> ( 8 - by ) ) )
			if n.rotate_left( count ) <> left or left.rotate_right( count ) <> n then
				wrong = wrong + 1
			endif
			var fits = count >= 0 and count < 8
			var shifted = n.shl_overflowing( count )
			var down = n.shr_overflowing( count )
			if shifted.value <> T.from_wrapped( bits << by ) or down.value <> ( number >> by ) as T or shifted.overflowed = fits or down.overflowed = fits then
				wrong = wrong + 1
			endif
			if n.try_shl( count ).has_value( ) <> fits or n.try_shr( count ).has_value( ) <> fits then
				wrong = wrong + 1
			endif
			if fits then
				if n.shl_checked( count ) <> n << count or n.shr_checked( count ) <> n >> count then
					wrong = wrong + 1
				endif
			endif
		next
		if n > 0 then
			var log = n.ilog2( )
			if ( 1 << log ) > number or ( 2 << log ) <= number or n.try_ilog2( ).value( ) <> log then
				wrong = wrong + 1
			endif
		elseif n.try_ilog2( ).has_value( ) then
			wrong = wrong + 1
		endif
		var exact = 1
		for exponent = 0 to 8
			wrong = wrong + Wrong( exact, n.pow_wrapped( exponent ), n.pow_saturated( exponent ), n.pow_overflowing( exponent ), n.try_pow( exponent ) )
			if n.try_pow( exponent ).has_value( ) then
				if n.pow( exponent ) as Int64 <> exact or n.pow_checked( exponent ) as Int64 <> exact then
					wrong = wrong + 1
				endif
			endif
			if exponent < 7 then
				exact = exact * number
			endif
		next
	next
	return wrong
endfunction

function WrongPairs( T as Type const ) as Int64
	var wrong = 0
	for a = T.Min as Int64 to T.Max as Int64 + 1
		for b = T.Min as Int64 to T.Max as Int64 + 1
			var x = a as T
			var y = b as T
			if x.abs_diff( y ) as Int64 <> std.math.abs( a - b ) then
				wrong = wrong + 1
			endif
			if b = 0 then
				if x.try_div_euclid( y ).has_value( ) or x.try_rem_euclid( y ).has_value( ) then
					wrong = wrong + 1
				endif
			else
				' a = whole * b + rest, where rest is from 0 to less than b's magnitude
				var rest = ( ( a % b ) + std.math.abs( b ) ) % std.math.abs( b )
				var whole = ( a - rest ) / b
				wrong = wrong + Wrong( whole, x.div_euclid_wrapped( y ), x.div_euclid_saturated( y ), x.div_euclid_overflowing( y ), x.try_div_euclid( y ) )
				var fits = x.try_div_euclid( y ).has_value( )
				if x.rem_euclid_wrapped( y ) as Int64 <> rest or x.rem_euclid_saturated( y ) as Int64 <> rest or x.rem_euclid_overflowing( y ).overflowed = fits or x.try_rem_euclid( y ).has_value( ) <> fits then
					wrong = wrong + 1
				endif
				if fits then
					if x.div_euclid( y ) as Int64 <> whole or x.div_euclid_checked( y ) as Int64 <> whole or x.rem_euclid( y ) as Int64 <> rest or x.rem_euclid_checked( y ) as Int64 <> rest then
						wrong = wrong + 1
					endif
				endif
			endif
		next
	next
	return wrong
endfunction

function WrongSigned( ) as Int64
	var wrong = 0
	for number = -128 to 128
		var n = number as Int8
		var size = std.math.abs( number )
		wrong = wrong + Wrong( size, n.abs_wrapped( ), n.abs_saturated( ), n.abs_overflowing( ), n.try_abs( ) )
		if n.unsigned_abs( ) as Int64 <> size or n.is_positive( ) <> ( number > 0 ) or n.is_negative( ) <> ( number < 0 ) or ( n.signum( ) as Int64 ) * size <> number then
			wrong = wrong + 1
		endif
		if n.as_unsigned( ) as Int64 <> ( number & 255 ) or n.as_unsigned( ).as_signed( ) <> n or n.try_as_unsigned( ).has_value( ) <> ( number >= 0 ) then
			wrong = wrong + 1
		endif
		if number > -128 then
			if n.abs( ) as Int64 <> size or n.abs_checked( ) as Int64 <> size then
				wrong = wrong + 1
			endif
		endif
	next
	return wrong
endfunction

function WrongUnsigned( ) as Int64
	var wrong = 0
	for number = 0 to 256
		var n = number as UInt8
		var power = 1
		while power < number
			power = power * 2
		wend
		var next_one = n.try_next_power_of_two( )
		if next_one.has_value( ) <> ( power < 256 ) or n.is_power_of_two( ) <> ( power = number ) or n.try_as_signed( ).has_value( ) <> ( number < 128 ) then
			wrong = wrong + 1
		endif
		if next_one.has_value( ) then
			if next_one.value( ) as Int64 <> power or n.next_power_of_two( ) as Int64 <> power then
				wrong = wrong + 1
			endif
		endif
	next
	return wrong
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", WrongBits( Int8 ) + WrongPairs( Int8 ), WrongBits( UInt8 ) + WrongPairs( UInt8 ) )
	std.io.println( "{} {}", WrongSigned( ), WrongUnsigned( ) )
	var n = -7 as Int32
	std.io.println( "{} {} {} {}", n.div_euclid( 2 ), n.rem_euclid( 2 ), n.div_euclid( -2 ), n.rem_euclid( -2 ) )
	' A power, or how far to shift, can be any integer
	std.io.println( "{} {} {} {} {} {}", 2.pow( 10 as UInt8 ), n.pow( 3 ), n.pow_saturated( 12 ), n.try_pow( 12 ), n.try_pow( -1 ), 0.pow( 0 ) )
	var low = Int128.Min
	std.io.println( "{} {} {} {}", low.unsigned_abs( ), low.abs_diff( Int128.Max ), ( ( 1 as UInt128 ) << 64 ).count_trailing_zeros( ), UInt128.Max.as_signed( ) )
	var word = UInt32( 305419896 )
	std.io.println( "{:x} {:x} {:x} {}", word.swap_bytes( ), word.reverse_bits( ), UInt64( 4660 ).swap_bytes( ).rotate_left( 32 ), Int64.Min.rotate_left( 1 ) )
	std.io.println( "{} {} {} {} {} {}", n.shl_wrapped( 34 ).abs( ) / 7, std.refl.hasmember( n, "pow" ), std.refl.hasmember( n, "as_signed" ), std.refl.hasmember( word, "as_signed" ), std.refl.hasmember( word, "abs" ), std.refl.hasmember( 1.5, "pow" ) )
	const next_one = UInt32( 65 ).next_power_of_two( )
	std.io.println( "{} {} {} {} {}", next_one, UInt32.Max.try_next_power_of_two( ), UInt128.Max.count_zeros( ), UInt32( 0 ).next_power_of_two( ), UInt8( 1 ).next_power_of_two( ) )
	' Worked out while compiling
	const five = 2.pow( 3 ) - 3
	const twenty_four = Int8( -7 ).div_euclid( 2 ).unsigned_abs( ) * 6
	std.io.println( "{} {} {}", five, twenty_four, Int8( 4 ).as_exact_unsigned( ) = UInt8( 4 ) )
	return 0
endfunction
