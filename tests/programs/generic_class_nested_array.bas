' EXPECT: exit 0
class A( of T )
	var x as T[]
endclass

function Main( ) as Int32
	var a as A( of Int32[] )
	_ = a
	return 0
endfunction
