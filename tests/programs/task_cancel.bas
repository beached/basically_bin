' EXPECT: exit 0
' OUTPUT: done false
' OUTPUT: The task was cancelled
' OUTPUT: free 1
' OUTPUT: dropped
' OUTPUT: The task took too long
' OUTPUT: The task took too long
' OUTPUT: result 7
' OUTPUT: The task was cancelled
' OUTPUT: The task was cancelled
' OUTPUT: all falsetrue
' OUTPUT: cancelled 20
' OUTPUT: 780
import std.task
import std.time

' Tokens: tasks that are cancelled, dropped or too late
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int64 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

' Works until it is cancelled
function Forever( token as std.task.Token ) as Int64
	var n = 0
	while true
		token.check( )
		n = n + 1
	wend
endfunction

function Outcome( of T )( task as Task( of T ) ) as String
	var mine = task
	var result = ""
	try
		result = "result " + std.task.wait( mine ) as String
	catch( e as std.task.CancelledError )
		result = e.message( )
	catch( e as std.task.TimeoutError )
		result = e.message( )
	endtry
	return result
endfunction

function Main( ) as Int32
	' Cancelled by hand
	var a = std.task.run( Forever )
	std.io.println( "done {}", std.task.wait_for( a, std.time.milliseconds( 5 ) ) )
	std.task.cancel( a )
	std.io.println( Outcome( a ) )
	' Dropped, which cancels it
	if true then
		var r = Res( 1 )
		var dropped = std.task.run( function( token )
			token.sleep( std.time.seconds( 60 ) )
			std.io.println( "not reached {}", r.id )
		endfunction )
		_ = dropped
		std.time.sleep( std.time.milliseconds( 20 ) )
	endif
	std.io.println( "dropped" )
	' Too late, whether the work looks at its token or not
	std.io.println( Outcome( std.task.timeout( std.task.run( Forever ), std.time.milliseconds( 5 ) ) ) )
	std.io.println( Outcome( std.task.timeout( std.task.run( function( )
		std.time.sleep( std.time.milliseconds( 200 ) )
		return 1
	endfunction ), std.time.milliseconds( 5 ) ) ) )
	' In time
	std.io.println( Outcome( std.task.timeout( std.task.run( function( ) 7 ), std.time.seconds( 60 ) ) ) )
	' A child's token is cancelled with its parent's
	var parent = std.task.run( function( token )
		var child = std.task.run( Forever, token )
		return std.task.wait( child )
	endfunction )
	std.task.cancel( parent )
	std.io.println( Outcome( parent ) )
	' A token of one's own, for several tasks
	var all as std.task.Token
	var tasks as Task( of Int64 )[]
	for i = 0 to 20
		tasks.append( std.task.run( Forever, all ) )
	next
	var limited = all.child( std.time.milliseconds( 5 ) )
	std.io.println( Outcome( std.task.run( Forever, limited ) ) )
	std.io.println( "all {}{}", all.is_cancelled( ), limited.is_cancelled( ) )
	all.cancel( )
	var cancelled = 0
	while tasks.size( ) > 0
		if Outcome( tasks.pop( ) ) = "The task was cancelled" then
			cancelled = cancelled + 1
		endif
	wend
	std.io.println( "cancelled {}", cancelled )
	' More timed waits than there are threads, each for a task that needs one
	var outer as Task( of Int64 )[]
	for i = 0 to 40
		outer.append( std.task.run( function( )
			var inner = std.task.run( function( ) i )
			return std.task.wait( std.task.timeout( inner, std.time.seconds( 60 ) ) )
		endfunction ) )
	next
	var total = 0
	while outer.size( ) > 0
		total = total + std.task.wait( outer.pop( ) )
	wend
	std.io.println( total as String )
	return 0
endfunction
