' EXPECT: exit 0
' The elements of a String are graphemes, however they are written
function Main( ) as Int32
	var composed = "\u00E9"
	var combining = "e\u0301"
	if composed.size( ) <> 1 or combining.size( ) <> 1 then
		return 1
	endif
	if composed.code_points( ).size( ) <> 1 or combining.code_points( ).size( ) <> 2 or combining.code_units( ).size( ) <> 3 then
		return 2
	endif
	' Canonically equivalent text is equal, also to ASCII: U+037E is ";"
	if composed <> combining or composed[0] <> combining[0] or "\u037E" <> ";" or composed = "e" then
		return 3
	endif
	' Written directly, in a mix of one to four units, flags and "\r\n"
	var s = "aé€😀🇨🇦🇺🇸\r\nz"
	if s.size( ) <> 8 or s[1] <> Char( "é" ) or s[4] <> Char( "🇨🇦" ) or s[5] <> Char( "🇺🇸" ) or s[6] <> Char( "\r\n" ) or s[7] <> Char( "z" ) then
		return 4
	endif
	' Backwards, so not from the cursor
	if s[3] <> Char( "😀" ) or s[0] <> Char( "a" ) then
		return 5
	endif
	' Changing a string forgets what was known of its Chars
	s[4] = Char( "x" )
	if s <> "aé€😀x🇺🇸\r\nz" or s.size( ) <> 8 then
		return 6
	endif
	s.append( "\u0301" )
	if s.size( ) <> 8 or s[7] <> Char( "z\u0301" ) then
		return 7
	endif
	' "\r" and "\n" become one Char when they meet
	var line = "a\r"
	line.append( "\n" )
	var three = "a\rb"
	three[2] = Char( "\n" )
	if line.size( ) <> 2 or three.size( ) <> 2 then
		return 8
	endif
	' Ordered by code point
	if not ( "z" < "é" ) or not ( "\uFFFD" < "😀" ) then
		return 9
	endif
	' Conversions
	var c = Char( "é" )
	if ( c as String ) <> "é" or ( "é" as Char ) <> c or ( CodePoint( "é" ) as Int32 ) <> 233 or "caf" + c <> "café" then
		return 10
	endif
	if String( "é".code_units( ) ) <> "é" then
		return 11
	endif
	return 0
endfunction
