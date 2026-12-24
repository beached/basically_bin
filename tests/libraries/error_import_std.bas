' EXPECT: error std is always there, so it is not imported.  These parts of it are: std.hash_map, std.task, std.time, std.calendar, std.time_zone, std.bitset
import std

function Main( args as String[] ) as Int32
	std.io.println( 1 )
	return 0
endfunction
