' EXPECT: trap
' MESSAGE: trap_message_nested.bas:9: Int32 overflow in pow_checked
' OUTPUT: before
' pow_checked multiplies with another of the library's functions

function Main( ) as Int32
	var n = 10 as Int32
	std.io.println( "before" )
	std.io.println( n.pow_checked( 10 ) )
	return 0
endfunction
