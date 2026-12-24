' EXPECT: trap
' FLAGS: -ftrapv
' Unsigned numbers too
function Main( ) as Int32
	var n = 0 as UInt32
	std.io.println( n - 1 )
	return 0
endfunction
