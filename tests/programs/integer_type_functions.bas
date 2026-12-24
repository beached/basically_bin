' EXPECT: exit 0
' OUTPUT: 0
' OUTPUT: nothing -56 127 true
' OUTPUT: nothing 255 0 true
' OUTPUT: nothing 18446744073709551611 0 true
' OUTPUT: 5 5 5 false
' OUTPUT: nothing -1 9223372036854775807 true
' OUTPUT: ff030201 10203ff -1 1023 -255
' OUTPUT: 200 -56
' Functions of the integer types, which make one of another integer or of bytes
function Show( T as Type const, n )
	var both = T.from_overflowing( n )
	std.io.println( "{} {} {} {}", T.try_from( n ), both.value, T.from_saturated( n ), both.overflowed )
endfunction

' Every Int16 as each of the types of 8 bits
function WrongNarrow( T as Type const ) as Int64
	var wrong = 0
	for number = Int16.Min as Int64 to Int16.Max as Int64 + 1
		var n = number as Int16
		var fits = number >= T.Min as Int64 and number <= T.Max as Int64
		var nearest = std.math.max( std.math.min( number, T.Max as Int64 ), T.Min as Int64 )
		if T.try_from( n ).has_value( ) <> fits or T.from_saturated( n ) as Int64 <> nearest or ( T.from_wrapped( n ) as Int64 - number ) % 256 <> 0 or T.from_overflowing( n ).overflowed = fits then
			wrong = wrong + 1
		elseif fits then
			if T.from_checked( n ) as Int64 <> number then
				wrong = wrong + 1
			endif
		endif
	next
	return wrong
endfunction

function Main( ) as Int32
	alias Small = Int8
	std.io.println( WrongNarrow( Int8 ) + WrongNarrow( UInt8 ) )
	Show( Int8, 200 )
	Show( UInt8, -1 )
	Show( UInt64, -5 as Int8 )
	Show( Int128, 5 as UInt8 )
	Show( Int64, UInt64.Max )
	var bytes = { 1 as UInt8 as Byte, 2 as UInt8 as Byte, 3 as UInt8 as Byte, 255 as UInt8 as Byte }
	std.io.println( "{:x} {:x} {} {} {}", UInt32.from_bytes_le( bytes ), UInt32.from_bytes_be( bytes ), Small.from_bytes_le( bytes, 3 ), Int16.from_bytes_be( bytes, 2 ), Int32.from_bytes_le( { 1 as UInt8 as Byte, 255 as UInt8 as Byte, 255 as UInt8 as Byte, 255 as UInt8 as Byte } ) )
	const kept = UInt8.from_wrapped( 456 )
	std.io.println( "{} {}", kept, Small.from_wrapped( kept ) )
	return 0
endfunction
