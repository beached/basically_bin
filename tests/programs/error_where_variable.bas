' EXPECT: error it cannot use x, which is a variable
function F( x ) as Int64 where x > 5
	return 1
endfunction

function Main( args as String[] ) as Int32
	var x = F( 1 )
	return 0
endfunction
