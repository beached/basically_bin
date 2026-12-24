' EXPECT: exit 0
' OUTPUT: 1220 360 220
' OUTPUT: 1024
import std.task

' Many tasks at once: errors, detached and dropped tasks, tasks that wait for tasks
const words = { "naïve", "café", "日本語" }
const title = "Grüße"

function Work( n as Int64 ) as String
	if n % 5 = 0 then
		throw "bad " + n as String
	endif
	if n % 7 = 0 then
		throw n
	endif
	return title + words[n % 3] + title.size( ) as String + words[n % 3].size( ) as String
endfunction

function Tree( depth as Int64 ) as Int64
	if depth = 0 then
		return 1
	endif
	var left = std.task.run( function( ) Tree( depth - 1 ) )
	var right = std.task.run( function( ) Tree( depth - 1 ) )
	if depth = 3 then
		var unused = std.task.run( function( ) Tree( depth - 1 ) )
		_ = unused
	endif
	return std.task.wait( left ) + std.task.wait( right )
endfunction

function Main( ) as Int32
	var good = 0
	var texts = 0
	var numbers = 0
	for round = 0 to 20
		var tasks as Task( of String )[]
		for i = 0 to 100
			tasks.append( std.task.run( function( ) Work( i ) ) )
			if i % 10 = 3 then
				std.task.detach( std.task.run( function( ) Work( i ) ) )
			endif
		next
		for i = 0 to 90
			try
				var text = std.task.wait( tasks.pop( ) )
				_ = text
				good = good + 1
			catch( _ as String )
				texts = texts + 1
			catch( _ as Int64 )
				numbers = numbers + 1
			endtry
		next
	next
	std.io.println( "{} {} {}", good, texts, numbers )
	std.io.println( Tree( 10 ) as String )
	return 0
endfunction
