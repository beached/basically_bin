' EXPECT: error Pre and Post cannot call 'Bump' because it takes a MUTABLE parameter
function Bump( x as Int64 mutable ) as Boolean
	x = x + 1
	return x > 0
endfunction

function CheckIt( x as Int64 mutable ) as Int64
	Pre( Bump( x ) )
	return x
endfunction

function Main( args as String[] ) as Int32
	var n = 1
	return CheckIt( n ) as Int32
endfunction
