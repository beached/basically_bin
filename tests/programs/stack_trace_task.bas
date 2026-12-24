' EXPECT: exit 0
' OUTPUT: Cannot 3
' An error keeps its trace when it leaves a task, which goes on where the task is
' waited for
import std.task

function Fail( n as Int64 ) as Int64
	if n > 0 then
		throw std.TracedError( "Cannot" )
	endif
	return n
endfunction

function Lines( text as String ) as Int64
	var count = 1
	foreach c in text
		if c as String = "\n" then
			count = count + 1
		endif
	next
	return count
endfunction

function Main( ) as Int32
	var failing = std.task.run( function( ) Fail( 1 ) )
	try
		std.io.println( std.task.wait( failing ) )
	catch( e as std.TracedError )
		std.io.println( "{} {}", e.message( ), Lines( e.stack_trace( ) ) )
	endtry
	return 0
endfunction
