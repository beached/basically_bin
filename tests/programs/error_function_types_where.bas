' EXPECT: error needs T is String, which is FALSE for T = Int64
function F( of T )( a as T, b as Int32 ) as Int32 where T is String
	return 1
endfunction

function Main( args as String[] ) as Int32
	return F( 3, 3 )
endfunction
