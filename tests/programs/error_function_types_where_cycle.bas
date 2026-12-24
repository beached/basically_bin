' EXPECT: error The WHERE of F depends on itself
function F( of T )( a as T[] ) as Int32 where std.refl.valid( F( a ) )
	return 1
endfunction

function Main( args as String[] ) as Int32
	return F( { 1 } )
endfunction
