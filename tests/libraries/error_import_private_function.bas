' EXPECT: error shapes.hidden is PRIVATE to library shapes
import shapes

function Main( args as String[] ) as Int32
	std.io.println( shapes.hidden( ) )
	return 0
endfunction
