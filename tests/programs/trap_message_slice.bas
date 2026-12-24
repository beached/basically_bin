' EXPECT: trap
' MESSAGE: trap_message_slice.bas:7: slice of 3 from 1 out of range for size 3 in Main
' A slice that is too long
function Main( ) as Int32
	var values = { 1, 2, 3 }
	var i = 3
	std.io.println( values.slice( 1, i ).size( ) )
	return 0
endfunction
