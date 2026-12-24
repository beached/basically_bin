' EXPECT: trap
' MESSAGE: trap_string_bytes_invalid.bas:6: text is not valid UTF-8 in String.String
' Bytes that are not valid UTF-8 are not a String
function Main( ) as Int32
	var bytes = { 104 as UInt8 as Byte, 255 as UInt8 as Byte }
	std.io.println( bytes as String )
	return 0
endfunction
