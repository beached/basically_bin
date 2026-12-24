' EXPECT: error cannot leave the function that made it
import std.task

function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var v = a.view( )
	var t = std.task.run( function( ) v[0] )
	std.io.println( "{}", t.await( ) )
	return 0
endfunction
