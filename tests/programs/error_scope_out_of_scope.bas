' EXPECT: error x is not declared
function Main( ) as Int32
	scope
		var x = 42
		_ = x
	endscope
	std.io.println( "{}", x )
	return 0
endfunction
