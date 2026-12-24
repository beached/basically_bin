' EXPECT: trap
' WARNING: warning_always_stops.bas:8: warning: the program always stops at a precondition violation
' FLAGS: -O2
' MESSAGE: warning_always_stops.bas:8: division by zero in Half
' Seen by the optimizer, through the call and the variable, after what the
' program prints
function Half( a as Int64, b as Int64 ) as Int64
	return a / b
endfunction

function Main( args as String[] ) as Int32
	var zero = 0
	std.io.println( "Starting {}", args.size( ) )
	return Half( 10, zero ) as Int32
endfunction
