' EXPECT: error t is used again later, so it is not moved
import std.task

function Main( args as String[] ) as Int32
	var t = std.task.run( function( ) 1 )
	var a = std.task.wait( t )
	var b = std.task.wait( t )
	return 0
endfunction
