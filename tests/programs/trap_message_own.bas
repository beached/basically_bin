' EXPECT: trap
' MESSAGE: trap_message_own.bas:7: 12 is more than 10 in Check
' A program's own message, which can be made when it is needed

function Check( n as Int64 ) as Int64
	if n > 10 then
		precondition_violation( std.format( "{} is more than {}", n, 10 ) )
	endif
	return n
endfunction

function Main( ) as Int32
	std.io.println( Check( 12 ) )
	return 0
endfunction
