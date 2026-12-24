' EXPECT: error The lambda at line 19 changes h while read uses it
' h refers to the memory of self, which read uses
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )

class Samples
	private var elements as Handle

	unsafe function Samples( )
		elements = calloc( 2, 8 )
	endfunction

	unsafe function ~Samples( )
		free( elements )
	endfunction

	unsafe function bad( )
		var h = elements
		read( unsafe function( v )
			free( h )
			std.io.println( v[1] )
		endfunction )
	endfunction

	unsafe function read( of F )( work as F )
		work( std.sys.view( Float64, elements, 2 ) )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var s as Samples
	s.bad( )
	return 0
endfunction
