' EXPECT: error In FUNCTION Main: The FOREACH element e is read-only, as it is a copy of what CLASS std.HashMap( of String, Int64 ) has
import std.hash_map

function Main( args as String[] ) as Int32
	var m as std.HashMap( of String, Int64 )
	foreach e in m
		e.value = 3
	next
	return 0
endfunction
