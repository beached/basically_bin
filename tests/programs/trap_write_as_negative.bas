' EXPECT: trap
' MESSAGE: trap_write_as_negative.bas:6: 8 bytes from index -1 out of range for size 20 in std.write_as
function Main( ) as Int32
	var bytes = Byte[20]
	var at = -1
	std.write_as( 5, bytes, at )
	return 0
endfunction
