' EXPECT: error In Square, used as a value: Argument 1 of Square needs Int64 but has String
function Square( x as Int64 ) as Int64
	return x * x
endfunction

function Apply( f, value )
	return f( value )
endfunction

function Main( args as String[] ) as Int32
	std.io.println( Apply( Square, "text" ) )
	return 0
endfunction
