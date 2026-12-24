' EXPECT: exit 0
' OUTPUT: 0 7 -42 9223372036854775807 -9223372036854775808
' OUTPUT: 18446744073709551615 255 -128 4000000000
' OUTPUT: 0.1 2.0 -0.0 0.5 1e+16 1e+300 5e-324 123456.789 -1.25
' OUTPUT: inf -inf nan
' OUTPUT: 0.1 16777216.0 3.4028235e+38
' OUTPUT: true false
function Join( parts as String[] ) as String
	var result = ""
	foreach part in parts
		if result.size( ) > 0 then
			result.append( " " )
		endif
		result.append( part )
	next
	return result
endfunction

function Main( ) as Int32
	var big = 9223372036854775807
	var small = -big - 1
	std.io.println( Join( { 0 as String, 7 as String, -42 as String, big as String, small as String } ) )
	var most = UInt64( 18446744073709551615 )
	var b = 255 as UInt8
	var c = -128 as Int8
	var d = 4000000000 as UInt32
	std.io.println( Join( { most as String, b as String, c as String, d as String } ) )
	var zero = 0.0
	std.io.println( Join( { 0.1 as String, 2.0 as String, ( -zero ) as String, 0.5 as String, 1e16 as String, 1e300 as String, 5e-324 as String, 123456.789 as String, -1.25 as String } ) )
	std.io.println( Join( { ( 1.0 / zero ) as String, ( -1.0 / zero ) as String, ( zero / zero ) as String } ) )
	var f = 0.1 as Float32
	var g = 16777216.0 as Float32
	var h = 3.4028235e38 as Float32
	std.io.println( Join( { f as String, g as String, h as String } ) )
	std.io.println( Join( { true as String, ( 1 > 2 ) as String } ) )
	' The text reads back as the same value
	if ( 0.1 + 0.2 ) as String <> "0.30000000000000004" then
		return 1
	endif
	return 0
endfunction
