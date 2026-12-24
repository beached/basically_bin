' EXPECT: error Int32.try_from() needs an integer, not a Float64
function Main( args as String[] ) as Int32
	std.io.println( Int32.try_from( 1.5 ).has_value( ) )
	return 0
endfunction
