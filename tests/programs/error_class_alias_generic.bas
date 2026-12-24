' EXPECT: error needs its types: Stack( of T )
class Stack( of T )
	alias Element = T
endclass

function Main( args as String[] ) as Int32
	var k as Stack.Element
	return 0
endfunction
