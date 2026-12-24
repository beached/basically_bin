' EXPECT: error it uses a task
import std.task

const x = std.task.wait( std.task.run( function( ) 1 ) )

function Main( args as String[] ) as Int32
	return 0
endfunction
