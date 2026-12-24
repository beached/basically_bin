' EXPECT: error The elements of an array literal must have one type after widening, not Int64 and Float64
function Main( args as String[] ) as Int32
	var a = {1, 2.5}
	return 0
endfunction
