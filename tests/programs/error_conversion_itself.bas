' EXPECT: error CLASS Point: OPERATOR AS Point is not needed, as a value converts to its own type
class Point
	var x = Int64( 0 )

	operator as Point
		return self
	endoperator
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
