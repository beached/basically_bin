' EXPECT: exit 0
' OUTPUT: 42 2 0
' OUTPUT: -17 3 0
' OUTPUT: 7 1 0
' OUTPUT: 99 0 1
' OUTPUT: 99 0 1
' OUTPUT: 99 0 1
' OUTPUT: 99 0 1
' OUTPUT: 99 0 1
' OUTPUT: 127 -128 255 0
' OUTPUT: 5 3 2
' OUTPUT: 5 4 2
' OUTPUT: 5 3 2
' OUTPUT: 5 0 1
' OUTPUT: 9223372036854775807 -9223372036854775808 18446744073709551615
' OUTPUT: 5 19 2
' OUTPUT: 5 20 2
' OUTPUT: 5 30 2
' OUTPUT: 2.5 3 0
' OUTPUT: -0.00125 8 0
' OUTPUT: 0.1 3 0
' OUTPUT: inf 3 0
' OUTPUT: 1.5 5 2
' OUTPUT: 1.5 4 2
' OUTPUT: 1.5 0 1
' OUTPUT: 640 2.5
' OUTPUT: 42 2 0
' OUTPUT: 2.5 3 0
' OUTPUT: 0.5 3 0
' OUTPUT: 12 2 0
' OUTPUT: 1 1 0
' OUTPUT: 15 2 0
' OUTPUT: 99 0 1
' OUTPUT: 3.5 3 0
' OUTPUT: 10 20 30
' OUTPUT: 123
' std.numeric.from_chars, for a String, Char8[] and Byte[]: value, count, status
alias num = std.numeric

function Show( text, value, start as Int64 = 0 )
	var v = value
	var r = num.from_chars( text, v, start )
	std.io.println( "{} {} {}", v, r.count, r.status )
endfunction

function Parsed( text as String, value )
	var v = value
	if not num.from_chars( text, v ).ok( ) then
		std.io.println( "not parsed: {}", text )
	endif
	return v
endfunction

function Bytes( text as String ) as Byte[]
	var bytes as Byte[]
	foreach unit in text.code_units( )
		bytes.append( unit as Byte )
	next
	return bytes
endfunction

' Worked out while compiling
function Known( ) as Int64
	var v = 0
	_ = num.from_chars( "123", v )
	return v
endfunction

const known = Known( )

function Main( ) as Int32
	' The longest number, and none
	Show( "42", 99 )
	Show( "-17 apples", 99 )
	Show( "007"  , 99, 2 )
	Show( "", 99 )
	Show( "+5", 99 )
	Show( " 5", 99 )
	Show( "-", 99 )
	Show( "12", 99, 2 )
	' The limits of each type, and one past them
	std.io.println( "{} {} {} {}", Parsed( "127", 5 as Int8 ), Parsed( "-128", 5 as Int8 ), Parsed( "255", 5 as UInt8 ), Parsed( "0", 5 as UInt16 ) )
	Show( "128", 5 as Int8 )
	Show( "-129", 5 as Int8 )
	Show( "256", 5 as UInt8 )
	Show( "-1", 5 as UInt8 )
	std.io.println( "{} {} {}", Parsed( "9223372036854775807", 5 ), Parsed( "-9223372036854775808", 5 ), Parsed( "18446744073709551615", 5 as UInt64 ) )
	Show( "9223372036854775808", 5 )
	Show( "18446744073709551616", 5 as UInt64 )
	Show( "100000000000000000000000000000x", 5 )
	' Floats
	Show( "2.5", 1.5 )
	Show( "-1.25e-3", 1.5 )
	Show( "0.1", 1.5 as Float32 )
	Show( "inf", 1.5 )
	Show( "1e999", 1.5 )
	Show( "1e99", 1.5 as Float32 )
	Show( "x", 1.5 )
	' One number after another
	var width = 0
	var height = 0.0
	var first = num.from_chars( "640x2.5", width )
	_ = num.from_chars( "640x2.5", height, first.count + 1 )
	std.io.println( "{} {}", width, height )
	' Units and bytes, which do not have to be UTF-8 after the number
	Show( "42;".code_units( ), 99 )
	Show( "x2.5".code_units( ), 1.5, 1 )
	Show( Bytes( "0.5" ), 1.5 as Float32 )
	var bytes = Bytes( "12" )
	bytes.append( 255 as UInt8 as Byte )
	Show( bytes, 99 )
	' In a String, a digit with an accent is not a digit.  In its units it is
	Show( "15\u0301", 99 )
	Show( "15\u0301".code_units( ), 99 )
	Show( "5\u0301", 99 )
	' start is in Chars
	Show( "\u00e9\u00e93.5\u00e9", 1.5, 2 )
	' Text with "\r\n", which is one Char
	var lines = "10\r\n20\r\n30"
	var a = 0
	var b = 0
	var c = 0
	_ = num.from_chars( lines, a )
	_ = num.from_chars( lines, b, 3 )
	_ = num.from_chars( lines, c, 6 )
	std.io.println( "{} {} {}", a, b, c )
	std.io.println( known )
	return 0
endfunction
