' EXPECT: error In FUNCTION Bad( of Int32 ).~Bad
class Bad( of T )
	var x as T

	function ~Bad( )
		x.Nope( )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var b as Bad( of Int32 )
	return 0
endfunction
