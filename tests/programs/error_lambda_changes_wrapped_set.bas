' EXPECT: error The lambda at line 50 changes s while read uses it
' r is given a Handle to the memory of elements by a member function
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
		var r = Ref( calloc( 1, 8 ) )
		r.set( elements )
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
