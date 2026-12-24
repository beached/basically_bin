' EXPECT: error C cannot pass a String to the CFUNCTION f
declare function g lib "basically_test_abi" ( f as cfunction( s as String ) )

unsafe function Main( args as String[] ) as Int32
	g( function( s ) s )
	return 0
endfunction
