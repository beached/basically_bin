' Runs until it is stopped.  Its only end is a precondition violation, but it may
' never get there, so compiling it gives no warning
function Main( args as String[] ) as Int32
	var n = 0
	loop
		std.io.println( "serving {}", n )
		n = n + args.size( )
		if n < 0 then
			precondition_violation( "count" )
		endif
	endloop
endfunction
