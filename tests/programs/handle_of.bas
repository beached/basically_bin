' EXPECT: exit 0
' OUTPUT: 7 3
' OUTPUT: 0 7 3
' OUTPUT: 5
class Small
	private var bytes as UInt8[const 4]

	' It writes to its own bytes
	unsafe function set( index as Int64, value as UInt8 )
		std.sys.store( std.sys.offset( std.sys.handle_to( bytes ), index ), value )
	endfunction

	unsafe function read( of F )( work as F )
		work( std.sys.view( UInt8, std.sys.handle_of( bytes ), 3 ) )
	endfunction

	function first( ) as UInt8
		return bytes[1]
	endfunction
endclass

unsafe function Main( ) as Int32
	var s as Small
	s.set( 1, 7 )
	s.set( 2, 3 )
	std.io.println( "{} {}", s.first( ), 3 )
	var copy = s
	copy.set( 0, 9 )
	s.read( function( v ) std.io.println( "{} {} {}", v[0], v[1], v[2] ) )

	var numbers = { 4, 5, 6 } as Int64[]
	std.io.println( std.sys.view( Int64, std.sys.offset( std.sys.handle_of( numbers ), 8 ), 1 )[0] )
	return 0
endfunction
