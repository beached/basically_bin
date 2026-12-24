' EXPECT: trap
' MESSAGE: Post( Result > 0 ) failed in Positive
function Positive( n as Int32 ) as Int32
	Post( Result > 0 )
	return n
endfunction

function Main( args as String[] ) as Int32
	return Positive( ( args.size( ) as Int32 ) - 1 )
endfunction
