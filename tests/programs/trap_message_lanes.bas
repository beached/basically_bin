' EXPECT: trap
' MESSAGE: trap_message_lanes.bas:7: 4 lanes from index 1 out of range for size 3 in Main
' Loading a vector
function Main( ) as Int32
	var values = { 1, 2, 3 } as Int32[]
	var i = 1
	std.io.println( std.simd.Int32x4( values, i ) )
	return 0
endfunction
