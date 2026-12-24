' EXPECT: trap
' MESSAGE: trap_message_dimension.bas:7: index 4 out of range for size 3 of dimension 1 in Main
' Of an array with more than one dimension, which of them
function Main( ) as Int32
	var i = 4
	var grid = Int32[2, 3]
	std.io.println( grid[1, i] )
	return 0
endfunction
