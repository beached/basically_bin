' EXPECT: error negate_wrapped needs a signed integer, not a UInt8
function Main( args as String[] ) as Int32
	var n = 5 as UInt8
	std.io.println( n.negate_wrapped( ) )
	return 0
endfunction
