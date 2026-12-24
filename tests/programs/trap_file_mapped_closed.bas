' EXPECT: trap
' There is nothing to read when it is not open
function Main( ) as Int32
	var f as std.io.MappedFile
	f.read( function( bytes ) std.io.println( bytes.size( ) ) )
	return 0
endfunction
