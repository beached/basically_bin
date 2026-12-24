' EXPECT: error the member variable wrapper is a Wrapper.  The member variables of a LAYOUT UNION
' The destructor of what Wrapper holds would run on whatever the union holds
class Inner layout c
	var x as Int64

	function ~Inner( )
		std.io.println( "gone {}", x )
	endfunction
endclass

class Wrapper layout c
	var inner as Inner
endclass

class Both layout union
	var number as Int64
	var wrapper as Wrapper
endclass

function Main( args as String[] ) as Int32
	var b as Both
	b.number = 42
	return 0
endfunction
