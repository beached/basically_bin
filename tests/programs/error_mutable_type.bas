' EXPECT: error so it must be a Int64, not a Int32
function Bump( value as Int64 mutable )
	value = value + 1
endfunction

function Main( args as String[] ) as Int32
	var n = Int32( 3 )
	Bump( n )
	return 0
endfunction
