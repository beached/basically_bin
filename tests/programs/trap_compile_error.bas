' EXPECT: trap
' When the program runs, std.compile_error is a precondition violation
function Main( args as String[] ) as Int32
	if args.size( ) < 100 then
		std.compile_error( "too few arguments" )
	endif
	return 0
endfunction
