' EXPECT: trap
' A negative number is not unsigned
function Main( ) as Int32
	var n = -1
	std.io.println( n.as_exact_unsigned( ) )
	return 0
endfunction
