' EXPECT: error A lane of a mask cannot be changed or passed as MUTABLE; use std.simd.select to make another
function Main( args as String[] ) as Int32
	var m = std.simd.Int32x4( 1 ) = std.simd.Int32x4( 1 )
	m[0] = FALSE
	return 0
endfunction
