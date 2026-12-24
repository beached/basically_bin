' EXPECT: exit 0
' OUTPUT: from C: é
' Calling C functions, with each kind of parameter and result
declare function abs lib "c" ( n as Int32 ) as Int32
declare function CLength lib "c" alias "strlen" ( text as CString ) as UInt64
declare function puts lib "c" ( text as CString ) as Int32
declare function atof lib "c" ( text as CString ) as Float64
declare function ToInt lib "c" alias "atoi" ( text as CString ) as Int32
declare function frexp lib "m" ( value as Float64, exponent as Int32 mutable ) as Float64
' Results can be left out, and arrays are pointers to their first element
declare function FillUnits lib "c" alias "memset" ( units as Char8[] mutable, value as Int32, count as UInt64 )
declare function CompareBytes lib "c" alias "memcmp" ( a as Byte[], b as Byte[], count as UInt64 ) as Int32

unsafe function Absolute( n as Int32 ) as Int32
	return abs( n )
endfunction

unsafe function Check( ) as Int32
	var text = "caf"
	text.append( "é" )
	if CLength( text ) <> 5 or CLength( "" ) <> 0 or text <> "café" then
		return 2
	endif
	if atof( "2.5" ) <> 2.5 or ToInt( "-42" ) <> -42 then
		return 3
	endif
	var exponent = 0 as Int32
	if frexp( 12.0, exponent ) <> 0.75 or exponent <> 4 then
		return 4
	endif
	' The units of a literal are read-only, so C is given a copy to change
	var original = "abcd".code_units( )
	var units = original
	FillUnits( units, 120, 3 )
	if String( units ) <> "xxxd" or String( original ) <> "abcd" then
		return 5
	endif
	var a = { 1 as Int8 as Byte, 2 as Int8 as Byte }
	var b = { 1 as Int8 as Byte, 3 as Int8 as Byte }
	if CompareBytes( a, b, 1 ) <> 0 or CompareBytes( a, b, 2 ) >= 0 then
		return 6
	endif
	_ = puts( "from C: é" )
	return 0
endfunction

function Main( ) as Int32
	if Absolute( -7 ) <> 7 then
		return 1
	endif
	return Check( )
endfunction
