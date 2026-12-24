' EXPECT: trap
' WARNING: warning_always_stops_literal.bas:5: warning: the program always stops at a precondition violation: division by zero
' Known without the optimizer
function Main( ) as Int32
	return (10 / 0) as Int32
endfunction
