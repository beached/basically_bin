' EXPECT: error Invariant requires member VAR x to be PRIVATE
class Bad
	var x = 0
	Invariant( x >= 0 )
endclass

function Main( args as String[] ) as Int32
	var b = Bad( )
	return b.x as Int32
endfunction
