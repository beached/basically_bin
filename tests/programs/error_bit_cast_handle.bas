' EXPECT: error Handle refers to memory
function Main( args as String[] ) as Int32
	var n = std.bit_cast( Handle, 5 )
	return 0
endfunction
