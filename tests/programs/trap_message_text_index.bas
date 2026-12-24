' EXPECT: trap
' MESSAGE: trap_message_text_index.bas:6: index 9 out of range for size 3 in String.operator []
' An index of a String, which is in the library
function Main( ) as Int32
	var i = 9
	std.io.println( "abc"[i] )
	return 0
endfunction
