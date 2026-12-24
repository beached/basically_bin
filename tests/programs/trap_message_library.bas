' EXPECT: trap
' MESSAGE: trap_message_library.bas:7: no value in Optional( of Int64 ).value
' A precondition violation in the library names the program's line that called
' it, however many of the library's functions are between them

function First( values as Optional( of Int64 ) ) as Int64
	return values.value( )
endfunction

function Main( ) as Int32
	std.io.println( First( Optional( of Int64 )( ) ) )
	return 0
endfunction
