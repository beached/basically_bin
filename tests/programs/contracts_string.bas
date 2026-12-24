' EXPECT: exit 0
' FLAGS: -fno-inline
function CharAt( s as String, index as Int64 ) as Char
	Pre( index >= 0 and index < s.size( ), "char {} out of range for size {}", index, s.size( ) )
	return s[index]
endfunction

function OptionalChar( flag as Boolean, s as String, index as Int64 ) as Int64
	Pre( not flag or ( index >= 0 and index < s.size( ) ) )
	if flag then
		return s[index].code_units( ).size( )
	endif
	return 0
endfunction

function NonEmpty( s as String ) as String
	Pre( s.size( ) > 0 )
	Post( Result.size( ) > 0 )
	return s
endfunction

function Main( ) as Int32
	var ascii = "hello"
	var short_utf8 = "éaé"
	var long_utf8 = "éaéaéaéaéaéaéaéaéaéaéaéaé"
	if CharAt( ascii, 1 ) <> Char( "e" ) then
		return 1
	endif
	if CharAt( short_utf8, 0 ) <> Char( "é" ) or CharAt( short_utf8, 1 ) <> Char( "a" ) then
		return 2
	endif
	if CharAt( long_utf8, 0 ) <> Char( "é" ) or CharAt( long_utf8, 24 ) <> Char( "é" ) then
		return 3
	endif
	short_utf8[1] = Char( "b" )
	if short_utf8 <> "éb\u00e9" then
		return 4
	endif
	if OptionalChar( false, "", 99 ) <> 0 or OptionalChar( true, short_utf8, 0 ) <> 2 then
		return 5
	endif
	if NonEmpty( long_utf8 ).size( ) <> 25 then
		return 6
	endif
	var n = 0
	var parsed = std.numeric.from_chars( "42", n )
	if parsed.count <> 2 or n <> 42 then
		return 7
	endif
	var units = ascii.code_units( )
	if units.find( units[1] ).value_or( -1 ) <> 1 then
		return 8
	endif
	return 0
endfunction
