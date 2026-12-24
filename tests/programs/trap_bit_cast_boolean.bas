' EXPECT: trap
' MESSAGE: trap_bit_cast_boolean.bas:5: bits are not a Boolean, which is 0 or 1 in std.bit_cast
function Main( ) as Int32
	var n = 2 as UInt8
	std.io.println( std.bit_cast( Boolean, n ) )
	return 0
endfunction
