' EXPECT: error Argument 1 of Zero must be a type, such as Int32, as the parameter T is a Type
function Zero( T as Type const ) as T
	return T( )
endfunction

function Main( args as String[] ) as Int32
	var x = Zero( 5 )
	return 0
endfunction
