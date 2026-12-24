' EXPECT: error needs its types: A( of T )
class A( of T )
	var x as T
endclass

function Main( args as String[] ) as Int32
	var a as A
	return 0
endfunction
