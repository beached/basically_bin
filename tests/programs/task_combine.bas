' EXPECT: exit 0
' OUTPUT: twice 40
' OUTPUT: 2
' OUTPUT: got 5
' OUTPUT: missing lost
' OUTPUT: kept 7
' OUTPUT: 124750
' OUTPUT: no lost
' OUTPUT: error 13
' OUTPUT: any
' OUTPUT: éok
' OUTPUT: -1
' OUTPUT: cancelled
' OUTPUT: timeout
' OUTPUT: 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 
' OUTPUT: all: missing a name
' OUTPUT: 0
' OUTPUT: won 99
' OUTPUT: 10
' OUTPUT: counted 6
' OUTPUT: true
import std.task
import std.time

' AndThen, Recover, All and Race
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int64 )
		id = n
	endfunction
endclass

class Missing
	var name = ""

	function Missing( name as String )
		self.name = name
	endfunction
endclass

' Its copies share a count in the C library, whose functions several threads can
' use at once
class Counted unsafe sendable
	private var h as Handle
	var n = 0

	unsafe function Counted( n as Int64 )
		self.n = n
	endfunction

	unsafe function Counted( other as Counted )
		n = other.n
	endfunction
endclass

function Forever( token as std.task.Token ) as Int64
	while true
		token.check( )
	wend
endfunction

function Find( name as String ) as String
	if name.size( ) > 3 then
		throw Missing( name )
	endif
	if name = "bad" then
		throw 13
	endif
	return "é" + name
endfunction

function Outcome( of T )( task as Task( of T ) ) as String
	var mine = task
	var result = ""
	try
		result = std.task.wait( mine ) as String
	catch( e as Missing )
		result = "missing " + e.name
	catch( _ as std.task.CancelledError )
		result = "cancelled"
	catch( _ as std.task.TimeoutError )
		result = "timeout"
	catch( e as Int64 )
		result = "error " + e as String
	endtry
	return result
endfunction

function After( n as Int64, ms as Int64 ) as Task( of Int64 )
	return std.task.run( function( token )
		token.sleep( std.time.milliseconds( ms ) )
		return n
	endfunction )
endfunction

function Fails( name as String ) as Task( of String )
	return std.task.run( function( ) Find( name ) )
endfunction

function Main( ) as Int32
	' AndThen: another type, a token, no result, errors that skip it
	std.io.println( Outcome( std.task.and_then( After( 20, 1 ), function( n ) "twice " + ( n * 2 ) as String ) ) )
	std.io.println( Outcome( std.task.and_then( After( 1, 0 ), function( n, token )
		token.check( )
		return n + 1
	endfunction ) ) )
	_ = std.task.wait( std.task.and_then( After( 5, 0 ), function( n )
		std.io.println( "got {}", n )
	endfunction ) )
	std.io.println( Outcome( std.task.and_then( Fails( "lost" ), function( s ) s + " never" ) ) )
	' It moves what cannot be copied from one to the next
	var made = std.task.run( function( ) Res( 6 ) )
	var kept = std.task.wait( std.task.and_then( made, function( r )
		r.id
		return Res( r.id + 1 )
	endfunction ) )
	std.io.println( "kept {}", kept.id )
	' A long chain, each in its turn
	var chain = After( 0, 0 )
	for i = 0 to 500
		chain = std.task.and_then( chain, function( n ) n + i )
	next
	std.io.println( Outcome( chain ) )
	' Recover: one type of error, any error, and one that is not recovered from
	std.io.println( Outcome( std.task.recover( Fails( "lost" ), Missing, function( e ) "no " + e.name ) ) )
	std.io.println( Outcome( std.task.recover( Fails( "bad" ), Missing, function( e ) "no " + e.name ) ) )
	std.io.println( Outcome( std.task.recover( Fails( "bad" ), function( ) "any" ) ) )
	std.io.println( Outcome( std.task.recover( Fails( "ok" ), function( ) "any" ) ) )
	std.io.println( Outcome( std.task.recover( std.task.timeout( std.task.run( Forever ), std.time.milliseconds( 5 ) ), std.task.TimeoutError, function( _ ) -1 ) ) )
	' Cancelling the last of a chain cancels what it waits for, and is not
	' recovered from
	var last = std.task.recover( std.task.and_then( std.task.run( Forever ), function( n ) n ), function( ) 0 )
	std.task.cancel( last )
	std.io.println( Outcome( last ) )
	std.io.println( Outcome( std.task.timeout( std.task.and_then( std.task.run( Forever ), function( n ) n ), std.time.milliseconds( 5 ) ) ) )
	' All: in order, or the first error, which cancels the rest
	var tasks as Task( of Int64 )[]
	for i = 0 to 30
		tasks.append( After( i, ( 30 - i ) % 4 ) )
	next
	foreach n in std.task.wait( std.task.all( tasks ) )
		std.io.print( "{} ", n )
	next
	std.io.println( "" )
	var some as Task( of Int64 )[]
	for i = 0 to 20
		some.append( After( i, 60000 ) )
	next
	some.append( std.task.run( function( ) Find( "a name" ).size( ) ) )
	var all = std.task.all( some )
	try
		std.io.println( std.task.wait( all ).size( ) as String )
	catch( e as Missing )
		std.io.println( "all: missing {}", e.name )
	endtry
	var none as Task( of Int64 )[]
	std.io.println( std.task.wait( std.task.all( none ) ).size( ) as String )
	' Race
	var racers as Task( of Int64 )[]
	for i = 0 to 20
		racers.append( After( i, 60000 ) )
	next
	racers.append( After( 99, 2 ) )
	std.io.println( "won {}", Outcome( std.task.race( racers ) ) )
	' Together
	var parts as Task( of Int64 )[]
	for i = 1 to 5
		parts.append( After( i, 1 ) )
	next
	std.io.println( Outcome( std.task.timeout( std.task.and_then( std.task.all( parts ), function( ns )
		var total = 0
		foreach n in ns
			total = total + n
		next
		return total
	endfunction ), std.time.seconds( 60 ) ) ) )
	' Dropped and detached
	for i = 0 to 20
		var dropped = std.task.and_then( std.task.run( Forever ), function( n ) n )
		_ = dropped
		std.task.detach( std.task.and_then( After( i, 1 ), function( n ) n ) )
	next
	var c = Counted( 3 )
	var shared = std.task.run( function( ) c.n )
	std.io.println( "counted {}", c.n + std.task.wait( shared ) )
	std.io.println( std.refl.sendable( Counted ) as String )
	return 0
endfunction
