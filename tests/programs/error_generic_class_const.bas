' EXPECT: error is the same for all of its types
class A( of T )
	const Z = T( )
	var x as T
endclass

function Main( args as String[] ) as Int32
	var a as A( of Int32 )
	return 0
endfunction
