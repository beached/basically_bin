' EXPECT: error T would be both Int32 and Int64
function F( of T )( a as T, b as T ) as Int32
	return 1
endfunction

function Main( args as String[] ) as Int32
	var a = 1 as Int32
	var b = 1 as Int64
	return F( a, b )
endfunction
