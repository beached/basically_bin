' EXPECT: error No FUNCTION matches the arguments of F.  One FUNCTION needs x is Int32, which is FALSE for x as Boolean
function F( x ) as Int64 where x is Int32
	return 1
endfunction

function F( x ) as Int64 where x is Int64
	return 1
endfunction

function Main( args as String[] ) as Int32
	var x = F( true )
	return 0
endfunction
