' EXPECT: exit 0
' OUTPUT: 42
' OUTPUT: caught The order is too large
' OUTPUT: caught 7 Low 0
' OUTPUT: finally
' OUTPUT: text
' OUTPUT: no Ann
' OUTPUT: 200
' The value of an Optional, or an error of any type
enum Reason
	Low
	High
endenum

class RangeError
	var reason as Reason
	var at as Int64

	function RangeError( reason as Reason, at as Int64 )
		self.reason = reason
		self.at = at
	endfunction
endclass

function Total( price as Int32, count as Int32 ) as Int32
	return price.try_mul( count ).value_or_throw( ErrorType( "The order is too large" ) )
endfunction

function Main( ) as Int32
	std.io.println( Total( 6, 7 ) )
	try
		std.io.println( Total( Int32.Max, 2 ) )
	catch( e as ErrorType )
		std.io.println( "caught {}", e.message( ) )
	endtry
	try
		var n = 0
		std.io.println( ( 10 ).try_div( n ).value_or_throw( RangeError( Reason.Low, 7 ) ) )
	catch( e as RangeError )
		std.io.println( "caught {} {} {}", e.at, e.reason, 0 )
	finally
		std.io.println( "finally" )
	endtry
	' The value can be an object, which is copied and stays
	var name = std.some( "text" )
	std.io.println( name.value_or_throw( 5 ) )
	name.clear( )
	try
		std.io.println( name.value_or_throw( "no Ann" ) )
	catch( e as String )
		std.io.println( e )
	endtry
	std.io.println( UInt8.try_from( 200 ).value_or_throw( 1 ) )
	return 0
endfunction
