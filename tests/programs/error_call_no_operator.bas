' EXPECT: error p has type P, which cannot be called
class P
	var a = 1
endclass

function Main( args as String[] ) as Int32
	var p = P( )
	p( )
	return 0
endfunction
