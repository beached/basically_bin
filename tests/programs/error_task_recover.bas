' EXPECT: error needs String is T, which is FALSE
import std.task

' Recovering gives the same type
function Main( args as String[] ) as Int32
	var t = std.task.recover( std.task.run( function( ) 1 ), function( ) "text" )
	return 0
endfunction
