' EXPECT: error A Boolean only combines with another Boolean
function Main( args as String[] ) as Int32
	var a = Int32( 1 )
	if ( a = 1 ) = a then
		return 1
	endif
	return 0
endfunction
