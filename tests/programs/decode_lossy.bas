' EXPECT: exit 0
' FLAGS: --allow-reserved
' How command line parameters are decoded: each byte that is not part of valid
' UTF-8 becomes U+FFFD
function Decode( values as Int32[] ) as String
	var units as Char8[]
	foreach v in values
		units.append( v as Char8 )
	next
	return __DecodeLossy( units )
endfunction

function Main( ) as Int32
	if __DecodeLossy( Char8[0] ) <> "" or Decode( { 97, 195, 169 } ) <> "aé" then
		return 1
	endif
	if Decode( { 97, 255, 98 } ) <> "a\uFFFDb" then
		return 2
	endif
	' "€" without its last unit, then a surrogate, which UTF-8 cannot hold
	if Decode( { 226, 130 } ) <> "\uFFFD\uFFFD" or Decode( { 237, 160, 128, 122 } ) <> "\uFFFD\uFFFD\uFFFDz" then
		return 3
	endif
	return 0
endfunction
