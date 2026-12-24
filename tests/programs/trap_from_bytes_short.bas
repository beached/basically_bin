' EXPECT: trap
' 3 bytes are not an Int32
function Main( ) as Int32
	var bytes = Byte[3]
	std.io.println( Int32.from_bytes_le( bytes ) )
	return 0
endfunction
