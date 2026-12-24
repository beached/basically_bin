' The Mandelbrot set, as in the Computer Language Benchmarks Game:
' https://benchmarksgame-team.pages.debian.net/benchmarksgame/description/mandelbrot.html
'
'   basically -O3 examples/mandelbrot.bas -o mandelbrot
'   ./mandelbrot 16000 > mandelbrot.pbm
'
' Writes an N by N bitmap of [-1.5-i, 0.5+i] to standard output, one bit for
' each pixel.  A vector has a lane for each of the 8 pixels in a byte
alias simd = std.simd

const iterations = 50
' When checking for early escape, test once per batch
const batch = 5

' The 8 pixels at cr + ci * i, the first in the highest bit.  Pixels that
' escape never come back, so testing them at the end is enough
function Pixels( cr as simd.Float64x8, ci as Float64, checkEscape as Boolean const ) as Byte
	var ci_v = simd.Float64x8( ci )
	var zr = cr
	var zi = ci_v
	var rr = zr * zr
	var ii = zi * zi
	for n = 0 to ( iterations - 1 ) / batch
		for m = 0 to batch
			zi = ( zr + zr ) * zi + ci
			zr = rr - ii + cr
			rr = zr * zr
			ii = zi * zi
		next
		if checkEscape and not simd.any( rr + ii <= 4.0 ) then
			return 0 as UInt8 as Byte
		endif
	next
	for m = 0 to ( iterations - 1 ) % batch
		zi = ( zr + zr ) * zi + ci
		zr = rr - ii + cr
		rr = zr * zr
		ii = zi * zi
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

function Main( args as String[] ) as Int32
	var size = 200
	if args.size( ) > 1 then
		var parsed = std.numeric.from_chars( args[1], size )
		if not parsed.ok( ) or parsed.count <> args[1].size( ) then
			size = 0
		endif
	endif
	if size < 1 then
		std.io.println( "usage: mandelbrot size" )
		return 1
	endif

	' Lane 0 is the low bit of simd.bits, but PBM puts the leftmost pixel in the high bit
	var lanes = simd.Float64x8( 7.0, 6.0, 5.0, 4.0, 3.0, 2.0, 1.0, 0.0 )
	var scale = 2.0 / size as Float64
	var xs = simd.Float64x8[( size + 7 ) / 8]
	for n = 0 to xs.size( )
		xs[n] = ( lanes + ( n * 8 ) as Float64 ) * scale - 1.5
	next

	std.io.out.println( "P4\n{} {}", size, size )
	var width = xs.size( )
	var image = Byte[size * width]
	for y = 0 to size
		Row( y, scale, xs, image.mutable_view( y * width, width ) )
	next
	' The pixels are bytes, not text
	std.io.out.write_bytes( image )
	return 0
endfunction
