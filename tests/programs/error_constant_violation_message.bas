' EXPECT: error it reached a precondition violation: too large
function Check( n as Int64 ) as Int64
	if n > 5 then
		precondition_violation( "too large" )
	endif
	return n
endfunction

function Main( args as String[] ) as Int32
	const x = Check( 7 )
	std.io.println( x )
	return 0
endfunction
