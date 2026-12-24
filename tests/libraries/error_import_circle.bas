' EXPECT: error ring_a imports ring_b imports ring_a
import ring_a

function Main( args as String[] ) as Int32
	std.io.println( 1 )
	return 0
endfunction
