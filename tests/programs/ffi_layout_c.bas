' EXPECT: exit 0
' A LAYOUT C class has the memory of a C struct: its member variables in the
' order they are declared, with C's padding.  It is passed to C as a pointer
class TimeVal layout c
	var seconds as Int64
	var microseconds as Int64
endclass

' Without LAYOUT C, b would come first, as it is the largest
class Mixed layout c
	var a = 1 as UInt8
	var b = &H02020202 as Int32
	var c = 3 as UInt8
	var flag = true
endclass

class Point layout c
	var x = 0 as Int32
	var y = 0 as Int32
endclass

' A LAYOUT C class can hold one
class Line layout c
	var start as Point
	var finish as Point
	var width = 1.5 as Float32
endclass

declare function gettimeofday lib "c" ( time as TimeVal mutable, zone as Handle ) as Int32
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )
declare function MixedToC lib "c" alias "memcpy" ( dest as Handle, source as Mixed, count as UInt64 ) as Handle
declare function PointsToC lib "c" alias "memcpy" ( dest as Handle, source as Point[], count as UInt64 ) as Handle
declare function LineToC lib "c" alias "memcpy" ( dest as Handle, source as Line, count as UInt64 ) as Handle
declare function MixedFromC lib "c" alias "memcpy" ( dest as Mixed mutable, source as Handle, count as UInt64 ) as Handle

' The bytes of a C struct, through C memory
unsafe function BytesOf( m as Mixed ) as UInt8[]
	var memory = calloc( 1, 12 )
	_ = MixedToC( memory, m, 12 )
	var result as UInt8[]
	copy_from_handle( memory, 12, result )
	free( memory )
	return result
endfunction

unsafe function Main( ) as Int32
	' C fills it in
	var now as TimeVal
	var noZone as Handle
	if gettimeofday( now, noZone ) <> 0 or now.seconds < 1700000000 then
		return 1
	endif
	if now.microseconds < 0 or now.microseconds >= 1000000 then
		return 2
	endif

	' char, 3 bytes of padding, int32, char, bool, 2 bytes of padding
	var m as Mixed
	var bytes = BytesOf( m )
	if bytes[0] <> 1 as UInt8 or bytes[4] <> 2 as UInt8 or bytes[7] <> 2 as UInt8 then
		return 3
	endif
	if bytes[8] <> 3 as UInt8 or bytes[9] <> 1 as UInt8 then
		return 4
	endif

	' And back
	var memory = calloc( 1, 12 )
	var changed as Mixed
	changed.b = 7
	changed.flag = false
	_ = MixedToC( memory, changed, 12 )
	var copy as Mixed
	_ = MixedFromC( copy, memory, 12 )
	if copy.b <> 7 or copy.flag or copy.c <> 3 as UInt8 then
		return 5
	endif
	free( memory )

	' An array of them is contiguous C structs
	var points = { Point( ), Point( ), Point( ) }
	points[1].x = 10
	points[2].y = 20
	var raw = calloc( 3, 8 )
	_ = PointsToC( raw, points, 24 )
	var ints as Int32[]
	copy_from_handle( raw, 6, ints )
	var back as Point[]
	copy_from_handle( raw, 3, back )
	free( raw )
	if ints[2] <> 10 or ints[5] <> 20 or back[1].x <> 10 or back[2].y <> 20 then
		return 6
	endif

	' Nested: Point, Point, Float32, 20 bytes
	var line as Line
	line.finish.y = 9
	var nested = calloc( 1, 20 )
	_ = LineToC( nested, line, 20 )
	copy_from_handle( nested, 5, ints )
	free( nested )
	if ints[3] <> 9 or ints[4] <> &H3FC00000 then
		return 7
	endif
	return 0
endfunction
