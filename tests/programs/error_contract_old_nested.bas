' EXPECT: error old( ) cannot be nested
function Bad( x as Int64 ) as Int64
	Post( Result = old( old( x ) ) )
	return x
endfunction

function Main( args as String[] ) as Int32
	return Bad( 1 ) as Int32
endfunction
