' EXPECT: exit 0
' OUTPUT: truefalse
' UNSAFE SENDABLE does not speak for the types of a generic class
class Raw
	private var h as Handle

	unsafe function Raw( )
	endfunction

	unsafe function Raw( _ as Raw )
	endfunction
endclass

class Holder( of T ) unsafe sendable
	private var h as Handle
	var item as T

	unsafe function Holder( )
	endfunction

	unsafe function Holder( _ as Holder( of T ) )
	endfunction
endclass

function Main( ) as Int32
	std.io.println( "{}{}", std.refl.sendable( Holder( of Int64 ) ), std.refl.sendable( Holder( of Raw ) ) )
	return 0
endfunction
