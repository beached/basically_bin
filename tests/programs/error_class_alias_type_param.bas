' EXPECT: error T is already the name of one of its types
class Stack( of T )
	alias T = Int64
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
