' EXPECT: trap
' MESSAGE: trap_message_index.bas:7: index -1 out of range for size 3 in Main
' An index and the size
function Main( ) as Int32
	var values = { 1, 2, 3 }
	var i = -1
	std.io.println( values[i] )
	return 0
endfunction
