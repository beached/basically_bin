' EXPECT: exit 0
' OUTPUT: 7 10 0 10
' OUTPUT: false
' OUTPUT: true
' OUTPUT: bye
' A WHERE, a CONST, an operator and a destructor in a generic class
function IsOrdered( T as Type const ) as Boolean
	return std.refl.valid( std.refl.value( T ) < std.refl.value( T ) )
endfunction

class Sorted( of T ) where IsOrdered( T )
	private var items as T[]
	const Limit = 10

	function Sorted( )
	endfunction

	function Sorted( first as T )
		items.append( first )
	endfunction

	function ~Sorted( )
		std.io.println( "bye" )
	endfunction

	operator []( n as Int64 ) as T
		return items[n]
	endoperator

	function max( ) as Int64
		return Limit
	endfunction

	function Zero( ) as T
		var f = function( ) as T
			return T( )
		endfunction
		return f( )
	endfunction
endclass

class P
	var x = 1
endclass

function Main( ) as Int32
	var s = Sorted( of Int32 )( 7 )
	std.io.println( "{} {} {} {}", s[0], s.max( ), s.Zero( ), Sorted.Limit )
	std.io.println( ( std.refl.valid( Sorted( of P )( ) ) ) as String )
	std.io.println( ( std.refl.valid( Sorted( of String )( ) ) ) as String )
	return 0
endfunction
