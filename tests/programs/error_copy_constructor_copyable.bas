' EXPECT: error CLASS Point: only a class that cannot otherwise be copied, as it holds a Handle, has a copy constructor
class Point
	var x = 0

	function Point( )
	endfunction

	unsafe function Point( other as Point )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var p as Point
	return 0
endfunction
