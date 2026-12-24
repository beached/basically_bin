' EXPECT: trap
' FLAGS: -ftrapv
' 256 does not fit
function Main( ) as Int32
	var n = 129 as UInt8
	std.io.println( n.next_power_of_two( ) )
	return 0
endfunction
