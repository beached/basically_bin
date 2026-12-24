' EXPECT: exit 0
' OUTPUT: 0 true true
' OUTPUT: 2 true true
' OUTPUT: 3 true true
' OUTPUT: 22 true true
' OUTPUT: 23 true true
' OUTPUT: 61 true true
' OUTPUT: 104 195 169 | 2 | true
' OUTPUT: hello world Jello
' OUTPUT: false false false false true
' OUTPUT: Not UTF-8
' OUTPUT: ell
' OUTPUT: {ff, 68} {ff, 68}
' Strings to the bytes of their UTF-8 and back
function RoundTrip( text as String )
	var bytes = text as Byte[]
	var decoded = std.try_decode_utf8( bytes )
	std.io.println( "{} {} {}", bytes.size( ), String( bytes ) = text, decoded.value( ) = text )
endfunction

function Bytes( values as Int64[] ) as Byte[]
	var result as Byte[]
	foreach value in values
		result.append( value as UInt8 as Byte )
	next
	return result
endfunction

function Decodes( values as Int64[] ) as Boolean
	return std.try_decode_utf8( Bytes( values ) ).has_value( )
endfunction

function Main( ) as Int32
	RoundTrip( "" )
	RoundTrip( "\r\n" )
	RoundTrip( "h\u00E9" )
	' The most that fits in a String, and one more
	RoundTrip( "1234567890123456789012" )
	RoundTrip( "12345678901234567890123" )
	RoundTrip( "\u00E9 is not ASCII, and this is long enough to be on the heap \u00E9" )
	var bytes = "h\u00E9" as Byte[]
	std.io.println( "{} {} {} | {} | {}", bytes[0] as UInt8, bytes[1] as UInt8, bytes[2] as UInt8, ( bytes as String ).size( ), "h\u00E9" = ( bytes as String ) )
	' The bytes are a copy
	var text = "hello"
	var changed = text as Byte[]
	changed[0] = 74 as UInt8 as Byte
	std.io.println( "{} {} {}", text, "world", changed as String )
	' Alone, cut short, a surrogate, and too long for its code point
	std.io.println( "{} {} {} {} {}", Decodes( { 255 } ), Decodes( { 104, 195 } ), Decodes( { 237, 160, 128 } ), Decodes( { 192, 128 } ), Decodes( { 104, 195, 169 } ) )
	try
		std.io.println( std.try_decode_utf8( Bytes( { 128 } ) ).value_or_throw( ErrorType( "Not UTF-8" ) ) )
	catch( e as ErrorType )
		std.io.println( e.message( ) )
	endtry
	' Printing them does not take them to be text
	var data = Bytes( { 255, 104 } )
	' A slice
	std.io.println( String( ( text as Byte[] ).slice( 1, 3 ) ) )
	std.io.println( "{} {}", data, std.format( "{}", data ) )
	return 0
endfunction
