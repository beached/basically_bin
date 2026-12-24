' EXPECT: error Argument 1 of Twice is the type Int32, but the parameter value takes a value
function Twice( value ) as Int64
	return 2
endfunction

function Main( args as String[] ) as Int32
	var x = Twice( Int32 )
	return 0
endfunction
