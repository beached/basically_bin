' The Mandelbrot set, as in the Computer Language Benchmarks Game, using
' every thread and algebraic floating-point ops (FMA):
' https://benchmarksgame-team.pages.debian.net/benchmarksgame/description/mandelbrot.html
'
'   basically -O3 examples/mandelbrot_tasks_fma.bas -o mandelbrot_tasks_fma
'   ./mandelbrot_tasks_fma 16000 > mandelbrot.pbm
'
' Writes an N by N bitmap of [-1.5-i, 0.5+i] to standard output, one bit for
' each pixel.  A vector has a lane for each of the 8 pixels in a byte, and tasks
' work out the rows.  mandelbrot_tasks.bas does the same with strict IEEE-754 ops
import std.task

alias simd = std.simd

' Each chunk holds consecutive rows in one slice of the image buffer
const rowsPerBlock = 64
const iterations = 50
' When checking for early escape, test once per batch
const batch = 5

' The 8 pixels at cr + ci * i, the first in the highest bit.  Pixels that
' escape never come back, so testing them at the end is enough
function Pixels( cr as simd.Float64x8, ci as Float64, checkEscape as Boolean const ) as Byte
	var zr = cr
	var zi = simd.Float64x8( ci )
	var rr = zr alg_mul zr
	var ii = zi alg_mul zi
	for n = 0 to ( iterations - 1 ) / batch
		for m = 0 to batch
			zi = ( zr + zr ) alg_mul zi alg_add ci
			zr = rr alg_sub ii alg_add cr
			rr = zr alg_mul zr
			ii = zi alg_mul zi
		next
		if checkEscape and not simd.any( rr + ii <= 4.0 ) then
			return 0 as UInt8 as Byte
		endif
	next
	for m = 0 to ( iterations - 1 ) % batch
		zi = ( zr + zr ) alg_mul zi alg_add ci
		zr = rr alg_sub ii alg_add cr
		rr = zr alg_mul zr
		ii = zi alg_mul zi
	next
	return simd.bits( rr + ii <= 4.0 ) as UInt8 as Byte
endfunction

function Row( y as Int64, scale as Float64, xs as simd.Float64x8[], row as MutableView( of Byte[] ) )
	Pre( row.size( ) = xs.size( ) )
	var ci = y as Float64 * scale - 1.0
	' Skip early escape tests when the previous byte had pixels in the set
	var checkEscape = true
	for n = 0 to row.size( )
		var cr = xs[n]
		var pixels as Byte
		if checkEscape then
			pixels = Pixels( cr, ci, true )
		else
			pixels = Pixels( cr, ci, false )
		endif
		row[n] = pixels
		checkEscape = ( pixels as UInt8 ) = 0
	next
endfunction

function Rows( first as Int64, scale as Float64, xs as simd.Float64x8[], block as MutableView( of Byte[] ) )
	var width = xs.size( )
	var count = block.size( ) / width
	for n = 0 to count
		Row( first + n, scale, xs, block.mutable_view( n * width, width ) )
	next
endfunction

function Main( args as String[] ) as Int32
	var size = 200
	if args.size( ) > 1 then
		var parsed = std.numeric.from_chars( args[1], size )
		if not parsed.ok( ) or parsed.count <> args[1].size( ) then
			size = 0
		endif
	endif
	if size < 1 then
		std.io.println( "usage: mandelbrot_tasks_fma size" )
		return 1
	endif

	' Lane 0 is the low bit of simd.bits, but PBM puts the leftmost pixel in the high bit
	var lanes = simd.Float64x8( 7.0, 6.0, 5.0, 4.0, 3.0, 2.0, 1.0, 0.0 )
	var scale = 2.0 / size as Float64
	var xs = simd.Float64x8[( size + 7 ) / 8]
	for n = 0 to xs.size( )
		xs[n] = ( lanes + ( n * 8 ) as Float64 ) * scale - 1.5
	next

	var width = xs.size( )
	var image = Byte[size * width]
	std.optimization.will_write_promise( image, 0, image.size( ) )
	std.task.parallel_for_chunks( image, rowsPerBlock * width, function( start, block )
		Rows( start / width, scale, xs, block )
	endfunction )

	std.io.out.println( "P4\n{} {}", size, size )
	' The pixels are bytes, not text
	std.io.out.write_bytes( image )
	return 0
endfunction
