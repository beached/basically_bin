' EXPECT: error size( 1 ) is out of range
function Main( args as String[] ) as Int32
	var a as Int32[const 3]
	return a.size( 1 ) as Int32
endfunction
