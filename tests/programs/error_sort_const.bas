' EXPECT: error sort( ) changes the array, and a CONST cannot be changed
' A CONST stays as it is
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	const a = { 2, 1 }
	a.sort( )
	return 0
endfunction
