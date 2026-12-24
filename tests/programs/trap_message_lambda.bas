' EXPECT: trap
' MESSAGE: trap_message_lambda.bas:8: index 3 out of range for size 3 in the lambda at line 8
' A lambda that the library calls is the program's

function Main( ) as Int32
	var values = { 3, 1, 2 }
	var text = "abc"
	text.read( function( units ) std.io.println( values[units.size( )] ) )
	return 0
endfunction
