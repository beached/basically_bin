' EXPECT: error The value of find() needs Int64 but has String
' The value is of the element type
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = { 1, 2 }
	a.find( "x" )
	return 0
endfunction
