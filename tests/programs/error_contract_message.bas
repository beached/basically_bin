' EXPECT: error Pre and Post message must be a string literal
function Bad( n as Int32 ) as Int32
	Pre( n > 0, n )
	return n
endfunction

function Main( args as String[] ) as Int32
	return Bad( 1 )
endfunction
