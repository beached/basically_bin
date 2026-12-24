' EXPECT: error has no constructor that takes no arguments
class P
	var x = 1

	function P( v as Int64 )
		x = v
	endfunction
endclass

function Main( args as String[] ) as Int32
	var a as P[const 3]
	return 0
endfunction
