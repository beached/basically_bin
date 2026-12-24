' EXPECT: exit 1
import std.task

' An error from a task that nothing catches
function Bad( ) as Int64
	throw ErrorType( "from a task", 3 )
endfunction

function Main( ) as Int32
	return std.task.wait( std.task.run( Bad ) ) as Int32
endfunction
