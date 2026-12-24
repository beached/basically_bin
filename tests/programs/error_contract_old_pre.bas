' EXPECT: error old( ) can only be used in Post
function Bad( x as Int64 ) as Int64
	Pre( old( x ) >= 0 )
	return x
endfunction

function Main( args as String[] ) as Int32
	return Bad( 1 ) as Int32
endfunction
