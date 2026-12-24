' EXPECT: error T would be both Int64 and Float64
function Same( of T )( a as T, b as T ) as Int32
	return 1
endfunction

function Main( args as String[] ) as Int32
	return Same( 1, 2.5 )
endfunction
