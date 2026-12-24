' EXPECT: error The lambda at line 49 changes s while read uses it
' r holds a Handle to the memory of elements, which its constructor is given
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )

class Ref
	private var memory as Handle

	unsafe function Ref( h as Handle )
		memory = h
	endfunction

	unsafe function set( h as Handle )
		memory = h
	endfunction

	unsafe function write( )
		std.sys.store( memory, 9.0 )
	endfunction

	unsafe function read( ) as Float64
		return std.sys.view( Float64, memory, 1 )[0]
	endfunction
endclass

class Samples
	private var elements as Handle

	unsafe function Samples( )
		elements = calloc( 2, 8 )
	endfunction

	unsafe function ~Samples( )
		free( elements )
	endfunction

	unsafe function change( )
		var r = Ref( elements )
		r.write( )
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
