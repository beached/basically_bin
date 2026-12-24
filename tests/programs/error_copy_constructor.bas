' EXPECT: error CLASS Counted: only a class that cannot otherwise be copied, as it holds a Handle, has a copy constructor
class Counted
	var copies = Int32( 0 )

	function Counted( )
	endfunction

	function Counted( other as Counted )
		copies = other.copies + 1
	endfunction
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
