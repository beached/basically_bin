' EXPECT: error The function given to find( ) has to take a Int64 and give a Boolean
' A test gives a Boolean
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var a = { 1, 2 }
	a.find( function( s ) s + 1 )
	return 0
endfunction
