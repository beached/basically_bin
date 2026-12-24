' EXPECT: trap
' A power that is not a whole number
function Main( ) as Int32
	var n = 2
	var by = -1
	std.io.println( n.pow_wrapped( by ) )
	return 0
endfunction
