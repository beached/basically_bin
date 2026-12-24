' EXPECT: exit 0
' OUTPUT: 9 8 tag
' OUTPUT: gone
' Objects that hold nothing are not passed: their type is in the function's
' name, and the function has a stand-in.  The driver test checks the
' signatures
function Square( x as Int64 ) as Int64
	return x * x
endfunction

function Apply( f, value )
	return f( value )
endfunction

class Tag
	function Name( ) as String
		return "tag"
	endfunction
endclass

function MakeTag( ) as Tag
	return Tag( )
endfunction

' A destructor runs code, so a Noisy is passed
class Noisy
	function ~Noisy( )
		std.io.println( "gone" )
	endfunction
endclass

function Keep( _ as Noisy ) as Int64
	return 1
endfunction

function Main( ) as Int32
	var twice = function( x as Int64 ) x * 2
	std.io.println( "{} {} {}", Apply( Square, 3 ), Apply( twice, 4 ), MakeTag( ).Name( ) )
	var n = Noisy( )
	return ( Keep( n ) - 1 ) as Int32
endfunction
