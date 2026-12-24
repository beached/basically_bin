' EXPECT: exit 0
' The escapes of string literals
function Units( s as String, expected as Int32[] ) as Boolean
	var units = s.code_units( )
	if units.size( ) <> expected.size( ) then
		return false
	endif
	for n = 0 to units.size( )
		if units[n] as Int32 <> expected[n] then
			return false
		endif
	next
	return true
endfunction

function Main( ) as Int32
	if not Units( "\a\b\t\n\v\f\r", { 7, 8, 9, 10, 11, 12, 13 } ) then
		return 1
	endif
	if not Units( "\\\"\'\?", { 92, 34, 39, 63 } ) then
		return 2
	endif
	if not Units( "\0a\101\x41\xC3\xA9", { 0, 97, 65, 65, 195, 169 } ) then
		return 3
	endif
	if not Units( "\u20AC\U0001F600", { 226, 130, 172, 240, 159, 152, 128 } ) then
		return 4
	endif
	return 0
endfunction
