' EXPECT: error The lambda at line 37 changes s while read uses it
' last( ) gives a Handle to the memory of elements, through data( )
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

	unsafe function data( ) as Handle
		return elements
	endfunction

	unsafe function last( ) as Handle
		var h = data( )
		return std.sys.offset( h, 8 )
	endfunction

	unsafe function change( )
		std.sys.store( last( ), 9.0 )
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
