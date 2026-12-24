' EXPECT: error performs I/O, system, assembly or task operations
function Loud( x as Int64 ) as Boolean
	std.io.println( "{}", x )
	return x > 0
endfunction

function CheckIt( x as Int64 ) as Int64
	Pre( Loud( x ) )
	return x
endfunction

function Main( args as String[] ) as Int32
	return CheckIt( 1 ) as Int32
endfunction
