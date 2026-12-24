' EXPECT: trap
' MESSAGE: bad counter -1
class Counter
	private var n = 0
	Invariant( n >= 0, "bad counter {}", n )

	function Counter( initial as Int64 )
		n = initial
	endfunction
endclass

function Main( ) as Int32
	var c = Counter( -1 )
	_ = c
	return 0
endfunction
