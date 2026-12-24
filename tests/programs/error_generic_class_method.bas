' EXPECT: error A( of Int32 ) is first used at line
class A( of T )
	var x as T

	function F( ) as Int32
		return x.Nope( )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var a as A( of Int32 )
	return a.F( )
endfunction
