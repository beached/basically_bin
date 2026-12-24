' EXPECT: error CLASS std.Bitset needs std.is_unsigned_integer( T ), which is FALSE for T = Int8
import std.bitset

function Main( args as String[] ) as Int32
	var b as std.Bitset( of Int8 )
	b.clear( )
	return 0
endfunction
