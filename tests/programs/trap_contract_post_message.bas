' EXPECT: trap
' MESSAGE: bad result 0 for 3
function Bad( n as Int32 ) as Int32
	Post( Result > 0, "bad result {} for {}", Result, n )
	return n - 3
endfunction

function Main( args as String[] ) as Int32
	return Bad( ( args.size( ) as Int32 ) + 2 )
endfunction
