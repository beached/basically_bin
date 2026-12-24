' EXPECT: error Reading U.a is an unsafe operation
class U layout union
	var a as Int64
	var b as Float64
endclass

function Main( args as String[] ) as Int32
	var u as U
	u.b = 1.0
	std.io.println( u.a )
	return 0
endfunction
