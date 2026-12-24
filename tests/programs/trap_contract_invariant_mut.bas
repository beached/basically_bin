' EXPECT: trap
' MESSAGE: bad counter -1
class Counter
	private var n = 0
	Invariant( n >= 0, "bad counter {}", n )

	function dec( )
		n = n - 1
	endfunction
endclass

function Main( ) as Int32
	var c = Counter( )
	c.dec( )
	return 0
endfunction
