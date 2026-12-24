' EXPECT: error Reading U.a is an unsafe operation
class U layout union
	var a as Int64
	var b as Float64
endclass

function Add( x as Int64 mutable )
	x = x + 1
endfunction

function Main( args as String[] ) as Int32
	var u as U
	Add( u.a )
	return 0
endfunction
