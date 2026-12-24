' EXPECT: trap
' MESSAGE: trap_read_as_short.bas:5: 4 bytes from index 1 out of range for size 4 in std.read_as
function Main( ) as Int32
	var bytes = Byte[4]
	std.io.println( std.read_as( Int32, bytes, 1 ) )
	return 0
endfunction
