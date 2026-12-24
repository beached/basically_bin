' EXPECT: trap
' MESSAGE: was 5 now 5
function BrokenBump( x as Int64 mutable )
	Post( x = old( x ) + 1, "was {} now {}", old( x ), x )
endfunction

function Main( ) as Int32
	var n = 5
	BrokenBump( n )
	return n as Int32
endfunction
