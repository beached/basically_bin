' EXPECT: error sort( ) needs a function that takes two Int64 values and gives a Boolean
' Not whether one comes first
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = { 1, 2 }
	a.sort( function( a, b ) a - b )
	return 0
endfunction
