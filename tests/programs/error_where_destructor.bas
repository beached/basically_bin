' EXPECT: error A destructor cannot have a WHERE
class C
	function ~C( ) where true
	endfunction
endclass

function Main( args as String[] ) as Int32
	var x = 1
	return 0
endfunction
