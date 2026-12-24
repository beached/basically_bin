' EXPECT: error changes f while read uses it
' The bytes that it is given would not be there any more
function Main( args as String[] ) as Int32
	var f = std.io.MappedFile( "any.txt" )
	f.read( function( bytes )
		f.close( )
		std.io.println( bytes.size( ) )
	endfunction )
	return 0
endfunction
