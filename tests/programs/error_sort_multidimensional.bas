' EXPECT: error sort( ) needs a one dimensional array, not a Int64[,]
' There is no one order of rows and columns
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = Int64[2, 2]
	a.sort( )
	return 0
endfunction
