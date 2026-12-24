' EXPECT: exit 0
' OUTPUT: 10000110 3 8
' OUTPUT: 3 134 true false
' OUTPUT: 00000110 true false false
' OUTPUT: 11111001 00000010 00000111 00000101
' OUTPUT: true false true
' OUTPUT: 18446744073709551615 64 true
' OUTPUT: 3 true true 128
' OUTPUT: 0 true
' OUTPUT: 5 2
' OUTPUT: 8 32 128
' OUTPUT: 0 wrong
' OUTPUT: 22 00010110
import std.bitset

' Every place and width of a group, against the arithmetic it stands for
function Wrong( ) as Int64
	var wrong = 0
	for first = 0 to 16
		for count = 1 to 17 - first
			var b = std.Bitset( of UInt16 )( 42435 as UInt16 )
			var scale = ( 1 as UInt64 ) << first
			var room = ( 1 as UInt64 ) << count
			var before = ( b.bits( ) as UInt64 / scale ) % room
			if b.get_field( first, count ) as UInt64 <> before then
				wrong = wrong + 1
			endif
			b.set_field( first, count, ( room - 1 ) as UInt16 )
			if b.bits( ) as UInt64 <> 42435 as UInt64 + ( room - 1 - before ) * scale then
				wrong = wrong + 1
			endif
		next
	next
	return wrong
endfunction

const flags = std.Bitset( of UInt32 )( 5 )

function Main( ) as Int32
	var b as std.Bitset( of UInt8 )
	b[7] = true
	b.set_field( 1, 2, 3 )
	std.io.println( "{} {} {}", b, b.count( ), b.size( ) )
	std.io.println( "{} {} {} {}", b.get_field( 1, 2 ), b.bits( ), b[7], b[0] )
	b[7] = false
	std.io.println( "{} {} {} {}", b, b.any( ), b.none( ), b.all( ) )

	var c = std.Bitset( of UInt8 )( 3 )
	std.io.println( "{} {} {} {}", !b, b & c, b | c, b ^ c )
	std.io.println( "{} {} {}", b = b, b = c, b <> c )

	var wide as std.Bitset( of UInt64 )
	wide.set_field( 0, 64, !( 0 as UInt64 ) )
	std.io.println( "{} {} {}", wide.get_field( 0, 64 ), wide.count( ), wide.all( ) )

	var widest as std.Bitset( of UInt128 )
	widest[127] = true
	widest[64] = true
	widest[0] = true
	std.io.println( "{} {} {} {}", widest.count( ), widest[127], widest[64], widest.size( ) )
	widest.clear( )
	std.io.println( "{} {}", widest.count( ), widest.none( ) )

	std.io.println( "{} {}", flags.bits( ), flags.count( ) )
	std.io.println( "{} {} {}", std.refl.bits( Byte ), std.refl.bits( Float32 ), std.refl.bits( UInt128 ) )
	std.io.println( "{} wrong", Wrong( ) )
	var some as std.Bitset( of UInt8 )
	some.set_bits( 1, 2, 4 )
	std.io.println( "{} {}", some.bits( ), some )
	return 0
endfunction
