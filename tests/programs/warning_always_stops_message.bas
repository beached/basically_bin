' EXPECT: trap
' WARNING: the program always stops at a precondition violation
' FLAGS: -O2
function Pick( n as Int64 ) as Int64
	if n < 1 then
		precondition_violation( "n is too small" )
	endif
	return 10 / n
endfunction

function Main( ) as Int32
	return Pick( 0 ) as Int32
endfunction
