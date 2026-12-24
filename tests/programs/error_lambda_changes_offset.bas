' EXPECT: error The lambda at line 68 changes s while read uses it
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )
declare function strlen lib "c" ( memory as Handle ) as UInt64

unsafe function Put( h as Handle, value as Float64 )
	std.sys.store( h, value )
endfunction

class Samples
	private var elements as Handle
	private var count = 2

	unsafe function Samples( )
		elements = calloc( 2, 8 )
	endfunction

	unsafe function ~Samples( )
		free( elements )
	endfunction

	unsafe function set( value as Float64 )
		std.sys.store( std.sys.offset( elements, 8 ), value )
	endfunction

	function set_twice( value as Float64 )
		set( value )
		set( value )
	endfunction

	unsafe function put( value as Float64 )
		Put( std.sys.offset( elements, 8 ), value )
	endfunction

	unsafe function copy_in( values as Float64[] )
		copy_to_handle( values, elements )
	endfunction

	unsafe function release( )
		free( elements )
	endfunction

	unsafe function length( ) as Int64
		return strlen( elements ) as Int64
	endfunction

	unsafe function first( ) as Float64
		var h as Handle
		h = calloc( 1, 8 )
		copy_to_handle( std.sys.view( Float64, elements, 1 ), h )
		var result = std.sys.view( Float64, h, 1 )[0]
		free( h )
		return result
	endfunction

	unsafe function read( of F )( work as F )
		work( std.sys.view( Float64, elements, count ) )
	endfunction
endclass

function Fill( to_fill as Samples )
	to_fill.set( 3.0 )
endfunction

function Main( args as String[] ) as Int32
	var s as Samples
	var other as Samples
	s.read( function( v )
		s.put( 9.0 )
		std.io.println( v[1] )
	endfunction )
	return 0
endfunction
