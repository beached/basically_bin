' EXPECT: error a is not declared
class P
	const a = 1
	private const b = 2
	var v = 0
endclass

function Main( args as String[] ) as Int32
	var p as P
	var x = a
	return 0
endfunction
