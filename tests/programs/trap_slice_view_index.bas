' EXPECT: trap
' The element is in the array, but not in the slice
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	std.io.println( "{}", a.slice( 0, 2 )[2] )
	return 0
endfunction
