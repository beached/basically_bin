' EXPECT: exit 0
' OUTPUT: 0
' An array of a generic class whose default constructor nothing uses
class Box( of T )
	private var item as T[]

	function Box( )
		Nonsense( )
	endfunction

	function Box( v as T )
		item.append( v )
	endfunction
endclass

function Main( ) as Int32
	var boxes as Box( of Int32 )[]
	std.io.println( boxes.size( ) as String )
	boxes.append( Box( of Int32 )( 1 ) )
	return 0
endfunction
