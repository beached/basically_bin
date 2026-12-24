' EXPECT: trap
' MESSAGE: a { does not end with }
' A format that is only known when the program runs is checked then

function Main( args as String[] ) as Int32
	var format = "{"
	if args.size( ) > 100 then
		format = args[0]
	endif
	std.io.println( std.format( format, 1 ) )
	return 0
endfunction
