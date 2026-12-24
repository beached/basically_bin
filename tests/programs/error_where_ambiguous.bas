' EXPECT: error The call of F is ambiguous
function F( x ) as Int64 where x is Int64
	return 1
endfunction

function F( x ) as Int64 where std.refl.valid( x + x )
	return 1
endfunction

function Main( args as String[] ) as Int32
	var x = F( 1 )
	return 0
endfunction
