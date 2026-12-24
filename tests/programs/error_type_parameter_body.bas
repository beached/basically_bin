' EXPECT: error In FUNCTION Doubled with T = Boolean
function Doubled( T as Type const, value as T ) as T
	return value + value
endfunction

function Main( args as String[] ) as Int32
	var x = Doubled( Boolean, true )
	return 0
endfunction
