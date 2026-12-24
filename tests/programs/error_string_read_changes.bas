' EXPECT: error The lambda at line 5 changes text while read uses it
' The units that it is given would not be there any more
function Main( args as String[] ) as Int32
	var text = "a text that is long enough to be on the heap"
	text.read( function( units )
		text.append( "x" )
		std.io.println( units.size( ) )
	endfunction )
	return 0
endfunction
