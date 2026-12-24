' EXPECT: exit 1
' WARNING: warning_always_throws_first.bas:8: warning: the program always ends with an error that nothing catches: ErrorType
' FLAGS: -O2
' The error is what ends it, not the division
function Main( ) as Int32
	var zero = 0
	if zero = 0 then
		throw ErrorType( "stopped", 1 )
	endif
	return (10 / zero) as Int32
endfunction
