' EXPECT: error find_any( ) needs an OPERATOR = for Res
class Res
	private var h as Handle
endclass

function Main( args as String[] ) as Int32
	var a as Res[]
	a.find_any( a )
	return 0
endfunction
