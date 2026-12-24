' EXPECT: error the member variable wrappers is a Wrapper[const 2].  The member variables of a LAYOUT UNION
class Inner layout c
	private var h as Handle

	function Inner( )
	endfunction

	unsafe function Inner( other as Inner )
		h = other.h
	endfunction
endclass

class Wrapper layout c
	var inner as Inner
endclass

class Arrays layout union
	var number as Int64
	var wrappers as Wrapper[const 2]
endclass

function Main( args as String[] ) as Int32
	var a as Arrays
	a.number = 43
	return 0
endfunction
