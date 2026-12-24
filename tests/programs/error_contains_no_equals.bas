' EXPECT: error contains( ) needs an OPERATOR = for Res
' Res cannot be compared
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = { Res( ) }
	a.contains( Res( ) )
	return 0
endfunction
