' EXPECT: error In FUNCTION Main: The lambda at line 7 changes m while update uses it
import std.hash_map

function Main( args as String[] ) as Int32
	var m as std.HashMap( of String, Int64 )
	m["a"] = 1
	m.update( "a", function( n as Int64 mutable ) m.clear( ) )
	return 0
endfunction
