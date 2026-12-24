' EXPECT: error std.task.__TakesValue( F, T ), which is FALSE
import std.task

' Work takes an element
function Main( args as String[] ) as Int32
	var a = { 1, 2 }
	std.task.parallel_map( a, function( s as String ) s )
	return 0
endfunction
