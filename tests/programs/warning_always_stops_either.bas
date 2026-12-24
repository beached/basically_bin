' EXPECT: trap
' WARNING: the program always stops at a precondition violation
' FLAGS: -O2
function Main( args as String[] ) as Int32
	var zero = 0
	if args.size( ) > 1 then
		std.io.println( "many" )
		return (10 / zero) as Int32
	endif
	precondition_violation( "too few" )
	return 0
endfunction
