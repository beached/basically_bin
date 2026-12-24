' EXPECT: error Res[][] cannot be copied, as its member h is a Handle
' As copyable as the innermost element
class Res
	private var h as Handle
endclass

function Main( args as String[] ) as Int32
	var a as Res[][]
	var b = a
	a.clear( )
	return 0
endfunction
