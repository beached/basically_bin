' EXPECT: error contains itself
class Self( of T )
	var x as Self( of T )
endclass

function Main( args as String[] ) as Int32
	var b as Self( of Int32 )
	return 0
endfunction
