' EXPECT: error std.io.File.println
' A mistake in a known format is a compile error that names the function
function Main( args as String[] ) as Int32
	var f = std.io.open_write( "/dev/null" )
	f.println( "{} {}", 1 )
	return 0
endfunction
