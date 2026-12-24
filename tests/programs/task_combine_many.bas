' EXPECT: exit 0
' OUTPUT: 25920 60
import std.task

' Tasks that finish while others are made to wait for them
function Maybe( n as Int64 ) as Int64
	if n % 9 = 0 then
		throw "no " + n as String
	endif
	return n
endfunction

function Main( ) as Int32
	var total = 0
	var errors = 0
	for round = 0 to 60
		var tasks as Task( of Int64 )[]
		for i = 0 to 30
			var t = std.task.and_then( std.task.run( function( ) Maybe( i ) ), function( n ) n + 1 )
			tasks.append( std.task.recover( t, String, function( e ) e.size( ) ) )
			var dropped = std.task.and_then( std.task.run( function( ) Maybe( i ) ), function( n ) n )
			_ = dropped
			std.task.detach( std.task.and_then( std.task.run( function( ) i as String ), function( s ) s + "x" ) )
		next
		foreach n in std.task.wait( std.task.all( tasks ) )
			total = total + n
		next
		var racers as Task( of Int64 )[]
		var some as Task( of Int64 )[]
		for i = 1 to 9
			racers.append( std.task.run( function( ) 7 ) )
			some.append( std.task.run( function( ) Maybe( i * 3 ) ) )
		next
		total = total + std.task.wait( std.task.race( racers ) )
		try
			total = total + std.task.wait( std.task.all( some ) ).size( )
		catch( _ as String )
			errors = errors + 1
		endtry
	next
	std.io.println( "{} {}", total, errors )
	return 0
endfunction
