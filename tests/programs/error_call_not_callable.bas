' EXPECT: error x has type Int64, which cannot be called
function Main( args as String[] ) as Int32
	var x = 5
	return x( 1 ) as Int32
endfunction
