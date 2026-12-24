' EXPECT: error The lambda at line 31 changes s while read uses it
' h and last refer to the memory of elements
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

	unsafe function change( )
		var h as Handle
		h = elements
		var last = std.sys.offset( h, 8 )
		std.sys.store( last, 9.0 )
	endfunction

	unsafe function read( of F )( work as F )
		work( std.sys.view( Float64, elements, 2 ) )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var s as Samples
	s.read( function( v )
		s.change( )
		std.io.println( v[1] )
	endfunction )
	return 0
endfunction
