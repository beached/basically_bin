' EXPECT: exit 0
' OUTPUT: false
' OUTPUT: true
' OUTPUT: timeout
' OUTPUT: timeout
' OUTPUT: timeout
' OUTPUT: cancelled
' OUTPUT: threw é
' OUTPUT: in time
import std.task
import std.time

' Time limits together with waiting, dropping, detaching and errors
function Slow( token as std.task.Token ) as String
	token.sleep( std.time.seconds( 60 ) )
	return "slow"
endfunction

function Outcome( task as Task( of String ) ) as String
	var mine = task
	var result = ""
	try
		result = std.task.wait( mine )
	catch( _ as std.task.CancelledError )
		result = "cancelled"
	catch( _ as std.task.TimeoutError )
		result = "timeout"
	catch( e as String )
		result = "threw " + e
	endtry
	return result
endfunction

function Limited( ms as Int64 ) as Task( of String )
	return std.task.timeout( std.task.run( Slow ), std.time.milliseconds( ms ) )
endfunction

function Main( ) as Int32
	' WaitFor on a Timeout, before and after its time
	var a = Limited( 40 )
	std.io.println( std.task.wait_for( a, std.time.milliseconds( 1 ) ) as String )
	std.io.println( std.task.wait_for( a, std.time.seconds( 60 ) ) as String )
	std.io.println( Outcome( a ) )
	' The earliest of two
	std.io.println( Outcome( std.task.timeout( Limited( 5 ), std.time.seconds( 60 ) ) ) )
	std.io.println( Outcome( std.task.timeout( Limited( 60000 ), std.time.milliseconds( 5 ) ) ) )
	' Dropped, detached and cancelled
	for i = 0 to 20
		var dropped = Limited( 60000 )
		_ = dropped
		std.task.detach( Limited( 5 ) )
	next
	var c = Limited( 60000 )
	std.task.cancel( c )
	std.io.println( Outcome( c ) )
	' The task's own error
	std.io.println( Outcome( std.task.timeout( std.task.run( function( ) as String
		if true then
			throw "é"
		endif
		return ""
	endfunction ), std.time.seconds( 60 ) ) ) )
	' Done, but waited for after its time
	var quick = std.task.timeout( std.task.run( function( ) "in time" ), std.time.milliseconds( 500 ) )
	std.time.sleep( std.time.milliseconds( 550 ) )
	std.io.println( Outcome( quick ) )
	return 0
endfunction
