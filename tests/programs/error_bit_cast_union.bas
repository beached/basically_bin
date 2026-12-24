' EXPECT: error Either is LAYOUT UNION
class Either layout union
	var a as Int64
	var b as Float64
endclass

function Main( args as String[] ) as Int32
	var n = std.bit_cast( Either, 5 )
	return 0
endfunction
