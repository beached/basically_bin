' EXPECT: exit 0
' OUTPUT: (1.0, 2.0, 3.0, 4.0)
' OUTPUT: (1.5, 2.5, 3.5, 4.5)
' OUTPUT: (2.0, 4.0, 6.0, 8.0)
' OUTPUT: (-1.0, -2.0, -3.0, -4.0)
' OUTPUT: (0, 0, 0, 0, 0, 0, 0, 0)
' OUTPUT: 10.0 (1.0, 2.0, 10.0, 4.0)
' OUTPUT: (false, false, true, true)
' OUTPUT: true false
' OUTPUT: (0.5, 0.5, 10.0, 4.0)
' OUTPUT: 17.0 1.0 10.0 4
' OUTPUT: (4.0, 1.5) 1.4142135623730951
' OUTPUT: 3 1.5 (1.0, 5.0)
' OUTPUT: (4, -8, 12, -16) (0, -1, 1, -2) (1, 2, 3, 4) (1, 0, 1, 0) (-2, 1, -3, 3)
' OUTPUT: (1.0, -2.0, 3.0, -4.0) (2, 3, -2, -3)
' OUTPUT: (3.0, 4.0, 5.0, 6.0)
' OUTPUT: 1.0 30.0 40.0 50.0 60.0 6.0
' OUTPUT: (7.0, 7.0, 7.0, 7.0, 7.0, 7.0, 7.0, 7.0) 56.0
' OUTPUT: (3.0, 3.0, 3.0, 9.0)
' OUTPUT: (103.0, 3.0, 3.0, 9.0)
' OUTPUT: (3.0, 5.0)
' OUTPUT: (true, false, true, false) (false, false, false, false) (true, true, true, true)
' OUTPUT: 4 (2, 5) 120
' OUTPUT: 7.0 (2.0, 3.0, -2.0, -3.0) 2.0
' OUTPUT: (4.0, 3.0, 2.0, 1.0) (1.0, 5.0, 2.0, 6.0) (1.0, 1.0)
' OUTPUT: (1, 2, 3, 4, 4, 3, 2, 1) 10.0
' Vectors: lanes of a number type, combined lane by lane
alias math = std.math
alias simd = std.simd
alias Shuffle = std.simd.shuffle
' A vector type can have a shorter name too
alias Float32x8 = std.simd.Float32x8

class Particle
	var position as simd.Float32x4
	var speed = simd.Float32x4( 1.0 )
endclass

function Bump( value as Float32 mutable )
	value = value + 100.0
endfunction

function Scale( v as simd.Float64x2 mutable, by as Float64 )
	v = v * by
endfunction

function Main( ) as Int32
	' Made from a value for each lane, one value for all, or all zeros
	var a = simd.Float32x4( 1.0, 2.0, 3.0, 4.0 )
	var b = simd.Float32x4( 0.5 )
	var zero as simd.Int32x8
	std.io.println( a as String )
	std.io.println( ( a + b ) as String )
	' A number combines with every lane
	std.io.println( ( a * 2.0 ) as String )
	std.io.println( ( -a ) as String )
	std.io.println( zero as String )
	' Lanes are read and written by number
	a[2] = 10.0
	std.io.println( "{} {}", a[2], a )
	' Comparisons give a mask
	var mask = a > simd.Float32x4( 2.5 )
	std.io.println( mask as String )
	std.io.println( "{} {}", simd.any( mask ), simd.all( mask ) )
	std.io.println( simd.select( mask, a, b ) as String )
	std.io.println( "{} {} {} {}", simd.sum( a ), simd.smallest( a ), simd.largest( a ), simd.lanes( a ) )
	' The math functions take numbers and vectors
	std.io.println( "{} {}", math.sqrt( simd.Float64x2( 16.0, 2.25 ) ), math.sqrt( 2.0 ) )
	std.io.println( "{} {} {}", math.min( 3, 7 ), math.max( -2.5, 1.5 ), math.max( simd.Float64x2( 1.0, -5.0 ), simd.Float64x2( -1.0, 5.0 ) ) )
	' Integer lanes: shifts, bitwise, Abs and division, each checked
	var i = simd.Int32x4( 1, -2, 3, -4 )
	std.io.println( "{} {} {} {} {}", i << 2, i >> 1, math.abs( i ), i & 1, simd.Int32x4( -4, 3, -6, 7 ) / 2 )
	' AS converts each lane; a lane that does not fit is a precondition violation
	std.io.println( "{} {}", i as simd.Float64x4, simd.Float32x4( 2.5, 3.9, -2.5, -3.9 ) as simd.Int32x4 )
	' Loading from and storing to an array checks the whole range once
	var values = { 1.0, 2.0, 3.0, 4.0, 5.0, 6.0 } as Float32[]
	var loaded = simd.Float32x4( values, 2 )
	std.io.println( loaded as String )
	simd.store( loaded * 10.0, values, 1 )
	var text = ""
	foreach v in values
		if text <> "" then
			text = text + " "
		endif
		text = text + v as String
	next
	std.io.println( text )
	' Arrays of wide vectors are aligned for them
	var wide = Float32x8[3]
	wide[1] = Float32x8( 7.0 )
	std.io.println( "{} {}", wide[1], simd.sum( wide[1] ) )
	' Members, MUTABLE lanes and MUTABLE vectors
	var p as Particle
	p.position = p.position + p.speed * 3.0
	p.position[3] = 9.0
	std.io.println( p.position as String )
	Bump( p.position[0] )
	std.io.println( p.position as String )
	var d = simd.Float64x2( 1.5, 2.5 )
	Scale( d, 2.0 )
	std.io.println( d as String )
	' Masks combine lane by lane with AND, OR and NOT
	var m = simd.Int32x4( 1, 2, 3, 4 ) = simd.Int32x4( 1, 0, 3, 0 )
	std.io.println( "{} {} {}", m, m and not m, m or not m )
	' Integer lanes can wrap
	var u = simd.UInt8x16( 250 )
	var n = 5
	std.io.println( "{} {} {}", u.add_wrapped( 10 )[0], simd.Int64x2( 10, 20 ) / simd.Int64x2( n, 4 ), simd.product( simd.Int32x4( 1, 4, 5, 6 ) ) )
	std.io.println( "{} {} {}", math.multiply_add( 2.0, 3.0, 1.0 ), math.round( simd.Float64x4( 1.5, 2.5, -1.5, -2.5 ) ), math.floor( 2.75 ) )
	' Shuffle takes lanes by constant numbers, from one vector or two
	var first = simd.Float32x4( 1.0, 2.0, 3.0, 4.0 )
	var second = simd.Float32x4( 5.0, 6.0, 7.0, 8.0 )
	std.io.println( "{} {} {}", simd.shuffle( first, 3, 2, 1, 0 ), Shuffle( first, second, 0, 4, 1, 5 ), simd.shuffle( first, 0, 0 ) )
	' Adding lanes in a fixed order: pairwise halves
	var halves = simd.shuffle( first, 0, 1 ) + simd.shuffle( first, 2, 3 )
	std.io.println( "{} {}", simd.shuffle( simd.Int32x4( 1, 2, 3, 4 ), 0, 1, 2, 3, 3, 2, 1, 0 ), halves[0] + halves[1] )
	return 0
endfunction
