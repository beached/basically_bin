' EXPECT: trap
' FLAGS: -ftrapv
' The lowest value has no positive one
function Main( ) as Int32
	var n = Int8.Min
	std.io.println( -n )
	return 0
endfunction
