' EXPECT: error passing a LAYOUT UNION that has a Float by value is not supported yet
class U layout union
	var a as Int64
	var b as Float64
endclass

declare function use lib "x" ( u as U byvalue )

function Main( args as String[] ) as Int32
	return 0
endfunction
