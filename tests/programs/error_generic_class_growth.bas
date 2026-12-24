' EXPECT: error uses itself with ever more types
class A( of T )
	var x as A( of A( of T ) )[]
endclass

function Main( args as String[] ) as Int32
	var a as A( of Int32 )
	return 0
endfunction
