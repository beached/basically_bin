' EXPECT: exit 0
' OUTPUT: 0.0
' OUTPUT: 0.0 a name that is long enough to be on the heap
' What change( ) writes to is not the memory of elements, though its objects
' hold Handles too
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
	private var name = "a name that is long enough to be on the heap"

	unsafe function Samples( )
		elements = calloc( 2, 8 )
	endfunction

	unsafe function ~Samples( )
		free( elements )
	endfunction

	function title( ) as String
		return name
	endfunction

	unsafe function change( )
		var r = Ref( elements )
		std.io.println( r.read( ) )
		var other = Ref( calloc( 1, 8 ) )
		other.write( )
		' A copy of a String has its own text
		var text = name
		text.append( "x" )
		var texts = { name, text }
		texts[0].append( name )
	endfunction

	unsafe function read( of F )( work as F )
		work( std.sys.view( Float64, elements, 2 ) )
	endfunction
endclass

function Main( ) as Int32
	var s as Samples
	s.read( function( v )
		s.change( )
		std.io.println( "{} {}", v[1], s.title( ) )
	endfunction )
	return 0
endfunction
