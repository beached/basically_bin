' EXPECT: exit 0
' Longer than the 64 Chars between the offsets a String keeps, in any order,
' and going through it with FOREACH
function Main( ) as Int32
	var letters = { "é", "b", "€", "e\u0301", "😀" }
	var s as String
	for n = 0 to 300
		s.append( letters[n % 5] )
	next
	if s.size( ) <> 300 then
		return 1
	endif
	' 7 and 300 have no common factor, so this visits every Char
	var at = 0
	for n = 0 to 300
		if s[at] <> Char( letters[at % 5] ) then
			return 2
		endif
		at = ( at + 7 ) % 300
	next
	var count = 0
	foreach c in s
		if c <> Char( letters[count % 5] ) then
			return 3
		endif
		count = count + 1
	next
	if count <> 300 then
		return 4
	endif
	' FOREACH can change the Chars
	var t = "aé" + "a"
	foreach c in t
		if c = Char( "a" ) then
			c = Char( "€" )
		endif
	next
	if t <> "€é€" then
		return 5
	endif
	return 0
endfunction
