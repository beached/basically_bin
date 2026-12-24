' EXPECT: trap
' FLAGS: -fwrapv
' MESSAGE: trap_add_checked.bas:7: Int32 overflow in add_checked
' add_checked does not depend on how the program is compiled
function Main( ) as Int32
	var n = Int32.Max
	std.io.println( n.add_checked( 1 ) )
	return 0
endfunction
