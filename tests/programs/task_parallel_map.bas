' EXPECT: exit 0
' OUTPUT: 150
' OUTPUT: naïveé bé é 日本é 5 1 0 2 4
' OUTPUT: 0123 9900 198
' OUTPUT: bad true
' OUTPUT: cancelled
' OUTPUT: 19019
import std.task
import std.time

' ParallelMap: order, moves, errors, tokens and nesting
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int64 )
		id = n
	endfunction
endclass

class Bad
	var n = 0

	function Bad( n as Int64 )
		self.n = n
	endfunction
endclass

function Same( a as Int64[], b as Int64[] ) as Boolean
	if a.size( ) <> b.size( ) then
		return false
	endif
	for i = 0 to a.size( )
		if a[i] <> b[i] then
			return false
		endif
	next
	return true
endfunction

function Square( n as Int64 ) as Int64
	return n * n
endfunction

function Numbers( count as Int64 ) as Int64[]
	var result as Int64[]
	for i = 0 to count
		result.append( i )
	next
	return result
endfunction

function Main( ) as Int32
	' In order, whatever the size
	var right = 0
	for size = 0 to 150
		var expected as Int64[]
		for i = 0 to size
			expected.append( i * i )
		next
		if Same( std.task.parallel_map( Numbers( size ), Square ), expected ) then
			right = right + 1
		endif
	next
	std.io.println( right as String )
	' Text to other types, and captured variables
	var words = { "naïve", "b", "", "日本" }
	var suffix = "é"
	foreach s in std.task.parallel_map( words, function( w ) w + suffix )
		std.io.print( "{} ", s )
	next
	foreach n in std.task.parallel_map( words, function( w ) w.size( ) )
		std.io.print( "{} ", n )
	next
	std.io.println( words.size( ) as String )
	' Rows, and what can only be moved, in and out
	foreach row in std.task.parallel_map( Numbers( 4 ), function( n ) Numbers( n ) )
		std.io.print( row.size( ) as String )
	next
	var rs as Res[]
	for i = 0 to 100
		rs.append( Res( i ) )
	next
	var total = 0
	var last = 0
	foreach r in std.task.parallel_map( rs, function( r ) Res( r.id * 2 ) )
		total = total + r.id
		last = r.id
	next
	std.io.println( " {} {}", total, last )
	' The first error cancels the rest, which would sleep for a minute
	try
		_ = std.task.parallel_map( Numbers( 100 ), function( n, token )
			if n >= 70 then
				throw Bad( n )
			endif
			token.sleep( std.time.seconds( 60 ) )
			return n
		endfunction )
		std.io.println( "not reached" )
	catch( e as Bad )
		std.io.println( "bad {}", e.n >= 70 )
	endtry
	' A token cancels it
	var limit as std.task.Token
	try
		_ = std.task.parallel_map( Numbers( 10 ), function( _, token )
			token.sleep( std.time.seconds( 60 ) )
		endfunction, limit.child( std.time.milliseconds( 5 ) ) )
	catch( _ as std.task.CancelledError )
		std.io.println( "cancelled" )
	endtry
	' Inside others
	var nested = std.task.parallel_map( Numbers( 40 ), function( n )
		var sum = 0
		foreach x in std.task.parallel_map( Numbers( n ), Square )
			sum = sum + x
		next
		return sum
	endfunction )
	std.io.println( nested[39] as String )
	return 0
endfunction
