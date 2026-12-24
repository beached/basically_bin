' EXPECT: error CLASS Node contains itself
class Node
	var next_one as Optional( of Node )
endclass

function Main( args as String[] ) as Int32
	var n as Node
	return 0
endfunction
