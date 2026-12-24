' EXPECT: exit 0
' OUTPUT: 17 true false
' OUTPUT: 5 (true, false, true, false)
' OUTPUT: caught
' Masks given by functions and passed straight to others
function Equal( v as std.simd.UInt8x16, x as UInt8 ) as std.simd.Booleanx16
	return v = std.simd.UInt8x16( x )
endfunction

function Same( mask as std.simd.Booleanx4 ) as std.simd.Booleanx4
	return mask
endfunction

function Checked( mask as std.simd.Booleanx4, fail as Boolean ) as std.simd.Booleanx4
	if fail then
		throw 1
	endif
	return Same( mask )
endfunction

function Main( ) as Int32
	var units = "alpha, beta, gamma".code_units( )
	var v = std.simd.UInt8x16( units, 0 )
	std.io.println( "{} {} {}", std.simd.bits( Equal( v, 97 as UInt8 ) ) & ( 31 as UInt64 ), std.simd.any( Equal( v, 98 as UInt8 ) ), std.simd.all( Equal( v, 98 as UInt8 ) ) )
	var numbers = { 1, 5, 1, 7 } as Int64[]
	var mask = std.simd.Int64x4( numbers, 0 ) = 1
	try
		std.io.println( "{} {}", std.simd.bits( Checked( Same( mask ), false ) ), Same( Checked( mask, false ) ) )
		std.io.println( "{}", Checked( mask, true ) )
	catch( _ as Int64 )
		std.io.println( "caught" )
	endtry
	return 0
endfunction
