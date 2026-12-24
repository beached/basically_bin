' EXPECT: trap
' MESSAGE: trap_ilog2_zero.bas:6: number is not more than 0 in ilog2
' 0 has no logarithm
function Main( ) as Int32
	var n = 0
	std.io.println( n.ilog2( ) )
	return 0
endfunction
