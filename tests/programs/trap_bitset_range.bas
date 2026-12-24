' EXPECT: trap
import std.bitset

function Main( ) as Int32
	var b as std.Bitset( of UInt8 )
	b.set_field( 6, 3, 0 )
	return 0
endfunction
