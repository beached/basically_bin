' EXPECT: trap
' MESSAGE: trap_shl_checked.bas:6: shift by a negative amount, or by at least the width of the type in shl_checked
' A shift by the width
function Main( ) as Int32
	var n = 1 as Int32
	std.io.println( n.shl_checked( 32 ) )
	return 0
endfunction
