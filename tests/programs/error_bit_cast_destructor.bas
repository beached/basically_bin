' EXPECT: error Noisy has a destructor
class Noisy
	var n = 0

	function ~Noisy( )
		std.io.println( n )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var n = std.bit_cast( Noisy, 5 )
	return 0
endfunction
