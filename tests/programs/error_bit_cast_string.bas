' EXPECT: error String refers to memory
function Main( args as String[] ) as Int32
	var n = std.bit_cast( Int64[const 4], "text" )
	return 0
endfunction
