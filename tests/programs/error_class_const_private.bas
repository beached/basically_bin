' EXPECT: error CONST P.b is PRIVATE to CLASS P
class P
	const a = 1
	private const b = 2
	var v = 0
endclass

function Main( args as String[] ) as Int32
	var p as P
	var x = P.b
	return 0
endfunction
