' EXPECT: exit 0
' OUTPUT: 5 16 41 nothing
' OUTPUT: 5 10 nothing
' OUTPUT: true false false true
' OUTPUT: true false true
' OUTPUT: 5 nothing 0 nothing
' OUTPUT: 1 2 true
' OUTPUT: 1 nothing true false
' OUTPUT: 1 true nothing
' OUTPUT: 3 5
' OUTPUT: 0 64 40 3
' OUTPUT: 37393 1
' OUTPUT: same
' find, contains, find_any and matches_at, which look at 16 units at a time
const comma = { 1, 44, 3 }.find( 44 ).value( )

function Random( seed as Int64 mutable, limit as Int64 ) as Int64
	seed = ( seed * 1103515245 + 12345 ) % 2147483648
	return ( seed / 65536 ) % limit
endfunction

function Index( found as Optional( of Int64 ) ) as Int64
	if found.has_value( ) then
		return found.value( )
	endif
	return -1
endfunction

function SlowFind( units as UInt8[], wanted as UInt8[], start as Int64 ) as Int64
	for i = start to units.size( )
		foreach w in wanted
			if units[i] = w then
				return i
			endif
		next
	next
	return -1
endfunction

function SlowMatches( units as UInt8[], index as Int64, other as UInt8[] ) as Boolean
	for i = 0 to other.size( )
		if index + i >= units.size( ) or units[index + i] <> other[i] then
			return false
		endif
	next
	return true
endfunction

function SlowText( units as Char8[], text as Char8[], start as Int64 ) as Int64
	for i = start to units.size( ) - text.size( ) + 1
		if String( units.slice( i, text.size( ) ) ) = String( text ) then
			return i
		endif
	next
	return -1
endfunction

' Every size and start up to a few times 64
function Same( ) as Boolean
	var seed = 7
	for size = 0 to 150
		var units as UInt8[]
		var text as Char8[]
		var rare = 1 + Random( seed, 60 )
		for i = 0 to size
			var unit = 97
			if Random( seed, rare ) = 0 then
				unit = 98 + Random( seed, 2 )
			endif
			units.append( unit as UInt8 )
			text.append( unit as Char8 )
		next
		for start = 0 to size + 2
			if Index( units.find( 98 as UInt8, start ) ) <> SlowFind( units, { 98 as UInt8 }, start ) then
				return false
			endif
			if Index( units.find_any( { 98 as UInt8, 99 as UInt8 }, start ) ) <> SlowFind( units, { 98 as UInt8, 99 as UInt8 }, start ) then
				return false
			endif
			if Index( text.find_any( "cb", start ) ) <> SlowFind( units, { 98 as UInt8, 99 as UInt8 }, start ) then
				return false
			endif
			if start <= size then
				var count = Random( seed, std.math.min( 20, size - start + 1 ) )
				var from = Random( seed, size - count + 1 )
				var other = units.slice( from, count )
				if units.matches_at( start, other ) <> SlowMatches( units, start, other ) or not units.matches_at( from, other ) then
					return false
				endif
				if count > 0 then
					other[Random( seed, count )] = 100 as UInt8
					if units.matches_at( from, other ) then
						return false
					endif
				endif
				if Index( text.find( String( text.slice( from, count ) ), start ) ) <> SlowText( text, text.slice( from, count ), start ) then
					return false
				endif
			endif
		next
	next
	return true
endfunction

function Main( ) as Int32
	var units = "alpha,beta\ngamma, true and a longer line,\r\nend".code_units( )
	std.io.println( "{} {} {} {}", units.find( "," ), units.find( ",", 6 ), units.find( "\r\n" ), units.find( "endless" ) )
	std.io.println( "{} {} {}", units.find_any( ",\n" ), units.find_any( ",\n", 6 ), units.find_any( "" ) )
	std.io.println( "{} {} {} {}", units.matches_at( 18, "true" ), units.matches_at( 19, "true" ), units.matches_at( units.size( ), "x" ), units.matches_at( units.size( ), "" ) )
	std.io.println( "{} {} {}", units.contains( "longer" ), units.contains( "longest" ), units.contains( "" ) )
	std.io.println( "{} {} {} {}", units.slice( 11 ).find( "," ), units.slice( 11, 3 ).find( "," ), units.find( "" ), units.find( "a", 99 ) )
	' Bytes
	var bytes = { ( 1 as UInt8 ) as Byte, ( 44 as UInt8 ) as Byte, ( 10 as UInt8 ) as Byte }
	std.io.println( "{} {} {}", bytes.find( ( 44 as UInt8 ) as Byte ), bytes.find( "\n" ), bytes.contains( "," ) )
	' Other arrays
	var numbers = { 5, 6, 7 } as Int64[]
	std.io.println( "{} {} {} {}", numbers.find_any( { 7, 6 } ), numbers.find_any( { 8 } ), numbers.matches_at( 1, { 6, 7 } ), numbers.matches_at( 2, { 7, 8 } ) )
	var names = { "Ann", "Bob" } as String[]
	std.io.println( "{} {} {}", names.find_any( { "x", "Bob" } ), names.matches_at( 0, { "Ann" } ), names.find( "A" ) )
	var fixed as UInt8[const 40]
	fixed[3] = 9 as UInt8
	fixed[5] = 8 as UInt8
	std.io.println( "{} {}", fixed.find( 9 as UInt8 ), fixed.find_any( { 8 as UInt8 } ) )
	std.io.println( "{} {} {} {}", std.math.count_trailing_zeros( 1 as UInt64 ), std.math.count_trailing_zeros( 0 as UInt64 ), std.math.count_trailing_zeros( ( 1 as UInt64 ) << 40 ), std.math.count_ones( 7 as UInt64 ) )
	std.io.println( "{} {}", std.simd.bits( std.simd.UInt8x16( units, 0 ) = 97 as UInt8 ), std.simd.bits( std.simd.Int64x2( numbers, 0 ) = 5 ) )
	if Same( ) then
		std.io.println( "same" )
	endif
	return ( comma - 1 ) as Int32
endfunction
