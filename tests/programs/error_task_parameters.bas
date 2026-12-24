' EXPECT: error needs std.task.__TakesNothingOrToken( F ), which is FALSE
import std.task

function Main( args as String[] ) as Int32
	var t = std.task.run( function( n as Int64 ) n )
	return 0
endfunction
