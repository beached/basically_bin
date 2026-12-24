' EXPECT: exit 0
' FLAGS: --allow-reserved
' The prelude's utf8proc intrinsics, which only the prelude can use
function Units( values as Int32[] ) as Char8[]
	var result as Char8[]
	foreach v in values
		result.append( v as Char8 )
	next
	return result
endfunction

' The number of graphemes in units, which are valid UTF-8
function Graphemes( units as Char8[] ) as Int64
	var count = 0
	var offset = 0
	var state = 0 as Int32
	var previous as CodePoint
	while offset < units.size( )
		var cp as CodePoint
		offset = offset + __utf8proc_iterate( units, offset, cp )
		if count = 0 or __utf8proc_grapheme_break_stateful( previous, cp, state ) then
			count = count + 1
		endif
		previous = cp
	wend
	return count
endfunction

function Main( ) as Int32
	' "é" as one code point, U+00E9: C3 A9
	var composed = Units( { 195, 169 } )
	var cp as CodePoint
	if __utf8proc_iterate( composed, 0, cp ) <> 2 or ( cp as Int32 ) <> 233 then
		return 1
	endif
	' A continuation unit cannot start a code point, and leaves cp unchanged
	if __utf8proc_iterate( composed, 1, cp ) >= 0 or ( cp as Int32 ) <> 233 then
		return 2
	endif
	' "é" as e followed by U+0301, a combining accent: 65 CC 81
	var decomposed = Units( { 101, 204, 129 } )
	if Graphemes( decomposed ) <> 1 or Graphemes( composed ) <> 1 then
		return 3
	endif
	' Normalizing composes it
	var normalized = __utf8proc_NFC( decomposed )
	if normalized.size( ) <> 2 or normalized[0] <> composed[0] or normalized[1] <> composed[1] then
		return 4
	endif
	if __utf8proc_NFC( Char8[0] ).size( ) <> 0 then
		return 5
	endif
	' A flag is two regional indicators, one grapheme; two flags are two
	var flags as Char8[]
	foreach v in { &H1F1E8, &H1F1E6, &H1F1FA, &H1F1F8 }
		__utf8proc_encode_char( v as CodePoint, flags )
	next
	if flags.size( ) <> 16 or Graphemes( flags ) <> 2 then
		return 6
	endif
	' "\r\n" is one grapheme
	if Graphemes( Units( { 13, 10, 97 } ) ) <> 2 then
		return 7
	endif
	return 0
endfunction
