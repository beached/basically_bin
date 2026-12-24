' EXPECT: error WHERE needs a Boolean, not Int64
function F( x ) as Int64 where 5
	return 1
endfunction

function Main( args as String[] ) as Int32
	var x = F( 1 )
	return 0
endfunction
