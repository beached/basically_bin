' EXPECT: error sort( ) needs an OPERATOR < for Res
' Res has no order
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = { Res( ) }
	a.sort( )
	return 0
endfunction
