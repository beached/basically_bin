' EXPECT: exit 0
' OUTPUT: nothing
' OUTPUT: error: bad input
' OUTPUT: Int16 first: 42
' OUTPUT: failure 7
' OUTPUT: text or number
' OUTPUT: something else
' OUTPUT:   rethrowing a Failure
' OUTPUT: caught again: 7
' OUTPUT: caught again, not a Failure
' OUTPUT: 0123
' OUTPUT: greeted
' OUTPUT: middle
' OUTPUT: integer 5
' OUTPUT: text x
' OUTPUT: floats 2
' OUTPUT: other
' catch( e ) gives an Any, which IS, THROW and SWITCH on types use.  SWITCH also
' works on Strings and floats, by comparing, and SWITCH std.refl.typeof chooses a CASE
' by the type of an expression when compiling
class Failure
	var code = 0

	function Failure( )
	endfunction

	function Failure( c as Int64 )
		code = c
	endfunction
endclass

function Fail( kind as Int64 )
	switch kind
	case 1
		throw ErrorType( "bad input" )
	case 2
		throw 42 as Int16
	case 3
		throw Failure( 7 )
	case 4
		throw "just text"
	case 5
		throw 1.5
	endswitch
endfunction

' catch( e ) is an Any.  SWITCH on it by type: one type narrows it
function Describe( kind as Int64 ) as String
	try
		Fail( kind )
	catch( e as Int16 )
		return "Int16 first: " + e as String
	catch( e )
		switch e
		case ErrorType
			return "error: " + e.message( )
		case Failure
			return "failure " + e.code as String
		case String, Int64
			return "text or number"
		default
			return "something else"
		endswitch
	endtry
	return "nothing"
endfunction

' IS on an Any, and throwing it again keeps its type
function Rethrow( kind as Int64 ) as String
	try
		try
			Fail( kind )
		catch( e as Any )
			if e is Failure then
				std.io.println( "  rethrowing a Failure" )
			endif
			throw e
		endtry
	catch( f as Failure )
		return "caught again: " + f.code as String
	catch( _ )
		return "caught again, not a Failure"
	endtry
	return "nothing"
endfunction

' SWITCH on a String compares with =, in order
function Command( word as String ) as Int64
	switch word
	case "stop", "halt"
		return 0
	case "go"
		return 1
	case "a" to "m"
		return 2
	default
		return 3
	endswitch
endfunction

' SWITCH on a value that is made, kept until the SWITCH ends
function Greeting( ) as String
	return "hello"
endfunction

function Sized( value ) as String
	switch std.refl.typeof( value )
	case Int8, Int16, Int32, Int64
		return "integer " + value as String
	case String
		return "text " + value
	case Float64[]
		return "floats " + value.size( ) as String
	default
		return "other"
	endswitch
endfunction

function Main( ) as Int32
	for kind = 0 to 6
		std.io.println( Describe( kind ) )
	next
	std.io.println( Rethrow( 3 ) )
	std.io.println( Rethrow( 1 ) )
	std.io.println( "{}{}{}{}", Command( "halt" ), Command( "go" ), Command( "cat" ), Command( "zebra" ) )
	switch Greeting( )
	case "hello"
		std.io.println( "greeted" )
	endswitch
	var fraction = 0.5
	switch fraction
	case 0.0 to 0.25
		std.io.println( "low" )
	case 0.25 to 0.75
		std.io.println( "middle" )
	endswitch
	std.io.println( Sized( 5 ) )
	std.io.println( Sized( "x" ) )
	std.io.println( Sized( { 1.0, 2.0 } ) )
	std.io.println( Sized( true ) )
	return 0
endfunction
