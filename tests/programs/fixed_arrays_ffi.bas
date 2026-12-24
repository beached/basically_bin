' EXPECT: exit 0
' OUTPUT: Linux 65
' OUTPUT: 4321.0 1.5 6.0
' OUTPUT: 60 10
' OUTPUT: 3 0 0 3
' Fixed arrays are C arrays: a member of a LAYOUT C class is C's char name[65],
' and an argument is a pointer to the first element

' Linux's struct utsname, six arrays of 65 chars
class UtsName layout c
	var sysname as Char8[const 65]
	var nodename as Char8[const 65]
	var release as Char8[const 65]
	var version as Char8[const 65]
	var machine as Char8[const 65]
	var domainname as Char8[const 65]
endclass

class Quad layout c
	var v as Float32[const 4]
endclass

declare function uname lib "c" ( name as UtsName mutable ) as Int32
declare function make_quad lib "basically_test_abi" ( a as Float32 ) as Quad
declare function weigh_quad lib "basically_test_abi" ( value as Quad byvalue ) as Float32
declare function sum_ints lib "basically_test_abi" ( values as Int32[const 3], count as Int32 ) as Int64
declare function memset lib "c" ( values as UInt8[const 4] mutable, value as Int32, count as UInt64 ) as Handle

' The text before the first 0
function Text( units as Char8[const 65] ) as String
	var n = 0
	while units[n] <> 0 as Char8
		n = n + 1
	wend
	return String( units.slice( 0, n ) )
endfunction

unsafe function Main( ) as Int32
	if std.target.os = "linux" then
		var name = UtsName( )
		if uname( name ) <> 0 then
			return 1
		endif
		std.io.println( "{} {}", Text( name.sysname ), name.machine.size( ) )
	endif
	var q = make_quad( 1.0 )
	var built = Quad( )
	built.v[0] = 1.5
	built.v[3] = 6.0
	std.io.println( "{} {} {}", weigh_quad( q ), built.v[0], built.v[3] )
	var ints = { 10, 20, 30 } as Int32[const 3]
	std.io.println( "{} {}", sum_ints( ints, 3 ), ints[0] )
	var bytes = { 1, 2, 3, 4 } as UInt8[const 4]
	var unused = memset( bytes, 0, 2 )
	_ = unused
	std.io.println( "{} {} {} {}", bytes[2], bytes[0], bytes[1], bytes[2] )
	return 0
endfunction
