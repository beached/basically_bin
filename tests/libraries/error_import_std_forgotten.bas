' EXPECT: error std.HashMap is in std.hash_map, which this file does not import.  Add: import std.hash_map
function Main( args as String[] ) as Int32
	var m as std.HashMap( of String, Int64 )
	return 0
endfunction
