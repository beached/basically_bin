' EXPECT: error a is a CONST of CLASS P, not of each object; use P.a
class P
	const a = 1
	private const b = 2
	var v = 0
endclass

function Main( args as String[] ) as Int32
	var p as P
	var x = p.a
	return 0
endfunction
