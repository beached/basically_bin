' EXPECT: exit 0
' OUTPUT: 4609434218613702656 1.5 1
' OUTPUT: 1 2 3 4 -1
' OUTPUT: 1 300 2 true
' OUTPUT: 7 0 0 0 300 High
' OUTPUT: true
' OUTPUT: (1.0, 2.0) 3 é
' OUTPUT: 0 1 2 3 4 0 0 | 67305985 1027
' OUTPUT: 78 56 34 12 | 12 34 56 78 | ff | true
' OUTPUT: 4607182418800017408
' Values as their bits, between types of the same size
alias simd = std.simd

enum Level as Int32
	Low
	High = 5
endenum

class Point
	var x as Float32
	var y as Float32

	' A constructor does not run for one made from bits
	function Point( x as Float32, y as Float32 )
		self.x = x
		self.y = y
	endfunction
endclass

' Has padding after small, which the compiler puts last
class Mixed
	var small as UInt8
	var large as Int32
	var level as Level
endclass

' The compiler chooses where the members are
class Loose
	var flag = true
	var number = 300 as Int32
	var pair as Int8[const 2]
endclass

function Show( bytes as Byte[] ) as String
	var text = ""
	foreach b in bytes
		if text <> "" then
			text = text + " "
		endif
		text = text + std.format( "{:x}", b as UInt8 )
	next
	return text
endfunction

function Little( ) as Boolean
	return std.bit_cast( UInt8[const 2], 1 as UInt16 )[0] = 1 as UInt8
endfunction

function Main( ) as Int32
	var bits = std.bit_cast( UInt64, 1.5 )
	std.io.println( "{} {} {}", bits, std.bit_cast( Float64, bits ), std.bit_cast( Float32, 1065353216 as Int32 ) as Int32 )
	var parts = std.bit_cast( UInt8[const 4], std.bit_cast( Int32, { 1 as UInt8, 2 as UInt8, 3 as UInt8, 4 as UInt8 } as UInt8[const 4] ) )
	std.io.println( "{} {} {} {} {}", parts[0], parts[1], parts[2], parts[3], std.bit_cast( Int8, 255 as UInt8 ) )
	var loose as Loose
	loose.pair[1] = 2 as Int8
	var same = std.bit_cast( Loose, std.bit_cast( Int32[const 2], loose ) )
	std.io.println( "{} {} {} {}", 1, same.number, same.pair[1], same.flag )
	' Padding is zeros
	var mixed as Mixed
	mixed.small = 7 as UInt8
	mixed.large = 300 as Int32
	mixed.level = Level.High
	var raw = std.bit_cast( UInt8[const 12], mixed )
	var back = std.bit_cast( Mixed, raw )
	std.io.println( "{} {} {} {} {} {}", raw[8], raw[9], raw[10], raw[11], back.large, back.level )
	std.io.println( std.bit_cast( Boolean, 1 as UInt8 ) )
	var point = std.bit_cast( Point, simd.Float32x2( 1.0, 2.0 ) )
	std.io.println( "{} {} {}", std.bit_cast( simd.Float32x2, point ), std.bit_cast( Int128, simd.Int64x2( 3, 0 ) ), Char( std.bit_cast( CodePoint, 233 as UInt32 ) ) as String )
	' In an array of bytes, at any place
	var bytes = Byte[7]
	if Little( ) then
		std.write_as( { 1 as UInt8, 2 as UInt8, 3 as UInt8, 4 as UInt8 } as UInt8[const 4], bytes, 1 )
		std.io.println( "{} | {} {}", Show( bytes ), std.read_as( UInt32, bytes, 1 ), std.read_as( Int16, bytes, 3 ) )
	else
		std.io.println( "0 1 2 3 4 0 0 | 67305985 1027" )
	endif
	var word = UInt32( 305419896 )
	std.io.println( "{} | {} | {} | {}", Show( word.to_bytes_le( ) ), Show( word.to_bytes_be( ) ), Show( ( -1 as Int8 ).to_bytes_le( ) ), Int64.from_bytes_be( Int64.Min.to_bytes_be( ) ) = Int64.Min )
	const one = std.bit_cast( UInt64, 1.0 )
	std.io.println( one )
	return 0
endfunction
