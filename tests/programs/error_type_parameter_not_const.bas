' EXPECT: error The parameter T is a type, so it must be CONST: T as Type const
function Zero( T as Type ) as T
	return T( )
endfunction

function Main( args as String[] ) as Int32
	var x = Zero( Int32 )
	return 0
endfunction
