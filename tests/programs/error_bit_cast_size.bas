' EXPECT: error std.bit_cast needs types of the same size, but Int64 is 8 bytes and Int32 is 4
function Main( args as String[] ) as Int32
	var n = 5
	std.io.println( std.bit_cast( Int32, n ) )
	return 0
endfunction
