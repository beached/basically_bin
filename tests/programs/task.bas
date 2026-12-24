' EXPECT: exit 0
' OUTPUT: 46368
' OUTPUT: héllo from a function
' OUTPUT: 21900
' OUTPUT: half 4
' OUTPUT: caught é is not even 7
' OUTPUT: free 2
' OUTPUT: back 12
' OUTPUT: no result
' OUTPUT: end
' OUTPUT: free 12
import std.task

' Tasks give results and errors, and own what they are given
class Res
	private var h as Handle
	var id = 0 as Int32

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

class NotEven
	var n = 0 as Int64
	var why = ""

	function NotEven( n as Int64 )
		self.n = n
		why = "é is not even " + n as String
	endfunction

	function message( ) as String
		return why
	endfunction
endclass

function Fib( n as Int64 ) as Int64
	if n < 2 then
		return n
	endif
	return Fib( n - 1 ) + Fib( n - 2 )
endfunction

function ForkFib( n as Int64 ) as Int64
	if n < 12 then
		return Fib( n )
	endif
	var a = std.task.run( function( ) ForkFib( n - 1 ) )
	var b = ForkFib( n - 2 )
	return std.task.wait( a ) + b
endfunction

function Half( n as Int64 ) as Int64
	if n % 2 = 1 then
		throw NotEven( n )
	endif
	return n / 2
endfunction

function Hello( ) as String
	return "héllo from a function"
endfunction

function Main( ) as Int32
	std.io.println( ForkFib( 24 ) as String )
	std.io.println( std.task.wait( std.task.run( Hello ) ) )
	' Many, with text that each has its own copy of
	var text = "naïve café"
	var sizes as Task( of Int64 )[]
	for i = 0 to 200
		sizes.append( std.task.run( function( ) text.size( ) + i ) )
	next
	var total = 0
	while sizes.size( ) > 0
		total = total + std.task.wait( sizes.pop( ) )
	wend
	std.io.println( total as String )
	' Errors go to whoever waits
	foreach n in { 8, 7 }
		var h = std.task.run( function( ) Half( n ) )
		try
			std.io.println( "half {}", std.task.wait( h ) )
		catch( e as NotEven )
			std.io.println( "caught {}", e.message( ) )
		endtry
	next
	' Objects that cannot be copied go in and come out
	var r = Res( 1 )
	var moved = std.task.run( function( ) as Res
		r.id = r.id + 1
		return Res( r.id + 10 )
	endfunction )
	var back = std.task.wait( moved )
	std.io.println( "back {}", back.id )
	' No result
	var done = std.task.run( function( )
		std.io.println( "no result" )
	endfunction )
	_ = std.task.wait( done )
	' Dropped: errors and results are destroyed
	for i = 0 to 50
		var dropped = std.task.run( function( ) Half( i ) )
		_ = dropped
		var words = std.task.run( function( ) { "a", "b", i as String } )
		_ = words
	next
	std.io.println( "end" )
	return 0
endfunction
