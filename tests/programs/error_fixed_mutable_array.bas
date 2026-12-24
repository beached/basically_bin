' EXPECT: error must be a Int32[], not a Int32[const 3]
function Grow( values as Int32[] mutable )
	values.append( 1 )
endfunction

function Main( args as String[] ) as Int32
	var a as Int32[const 3]
	Grow( a )
	return 0
endfunction
