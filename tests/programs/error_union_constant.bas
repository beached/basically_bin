' EXPECT: error which cannot be a constant
class U layout union
	var a as Int64
	var b as Float64
endclass

function Made( ) as U
	var u as U
	return u
endfunction

const c = Made( )

function Main( args as String[] ) as Int32
	return 0
endfunction
