' EXPECT: error Argument 1 of Bump is passed to the MUTABLE parameter value, so it must be a variable
function Bump( value as Int32 mutable )
	value = value + 1
endfunction

function Main( args as String[] ) as Int32
	Bump( 3 )
	return 0
endfunction
