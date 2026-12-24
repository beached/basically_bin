' EXPECT: exit 0
' OUTPUT: operator, method, getter:
' OUTPUT:   too much
' OUTPUT:   method
' OUTPUT:   cell 1
' OUTPUT:   cell 2
' OUTPUT:   end in loop body
' OUTPUT:   no cell 2
' OUTPUT: generic:
' OUTPUT:   5
' OUTPUT:   float -2.5
' OUTPUT: moved, not copied:
' OUTPUT:   acquired
' OUTPUT:   caught failure
' OUTPUT:   again failure
' OUTPUT: try in finally:
' OUTPUT:   body
' OUTPUT:   caught in finally 3
' Errors from operators, methods, OPERATOR [] in FOREACH and generic functions,
' errors that can only be moved, and a TRY inside a FINALLY
class Tracked
	var name = ""

	function Tracked( n as String )
		name = n
	endfunction

	function ~Tracked( )
		std.io.println( "  end {}", name )
	endfunction
endclass

' Can only be moved, as it holds a Handle
class Resource
	private var handle as Handle
	var name = ""

	function Resource( n as String )
		name = n
	endfunction
endclass

class Grid
	var cells = { 1, 2, 3 }

	function size( ) as Int64
		return cells.size( )
	endfunction

	operator []( index as Int64 ) as Int64
		if index = 2 then
			throw "no cell " + index as String
		endif
		return cells[index]
	endoperator

	function check( ) as Boolean
		throw ErrorType( "method" )
	endfunction
endclass

class Money
	var cents = 0

	function Money( c as Int64 )
		cents = c
	endfunction
endclass

operator +( a as Money, b as Money ) as Money
	if a.cents + b.cents > 100 then
		throw ErrorType( "too much" )
	endif
	return Money( a.cents + b.cents )
endoperator

' Each instance throws its own type
function Positive( value )
	alias Kind = std.refl.typeof( value )
	if value < 0 as Kind then
		throw value
	endif
	return value
endfunction

function Acquire( fail as Boolean ) as Resource
	var r = Resource( "acquired" )
	if fail then
		throw Resource( "failure" )
	endif
	return r
endfunction

function Main( ) as Int32
	std.io.println( "operator, method, getter:" )
	try
		var m = Money( 60 ) + Money( 60 )
		_ = m
	catch( e as ErrorType )
		std.io.println( "  {}", e.message( ) )
	endtry
	var g as Grid
	try
		_ = g.check( )
	catch( e as ErrorType )
		std.io.println( "  {}", e.message( ) )
	endtry
	try
		var t = Tracked( "in loop body" )
		_ = t
		foreach cell in g
			std.io.println( "  cell {}", cell )
		next
	catch( e as String )
		std.io.println( "  {}", e )
	endtry

	std.io.println( "generic:" )
	try
		std.io.println( "  {}", Positive( 5 ) )
		_ = Positive( -2.5 )
	catch( _ as Int64 )
		std.io.println( "  never" )
	catch( e as Float64 )
		std.io.println( "  float {}", e )
	endtry

	std.io.println( "moved, not copied:" )
	try
		var r = Acquire( false )
		std.io.println( "  {}", r.name )
		_ = Acquire( true )
	catch( e as Resource )
		std.io.println( "  caught {}", e.name )
		try
			throw
		catch( again as Resource )
			std.io.println( "  again {}", again.name )
		endtry
	endtry

	std.io.println( "try in finally:" )
	try
		std.io.println( "  body" )
	finally
		try
			throw 3
		catch( n as Int64 )
			std.io.println( "  caught in finally {}", n )
		endtry
	endtry
	return 0
endfunction
