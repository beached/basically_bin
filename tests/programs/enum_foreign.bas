' EXPECT: exit 0
' OUTPUT: letter 97
' OUTPUT: minus

enum Letter as Int32
	letter = 97
	capital = 65
endenum

enum Sign as Int32
	minus = -7
	plus = 7
endenum

declare function to_lower lib "c" alias "tolower" ( c as Letter ) as Letter
declare function flip lib "c" alias "abs" ( c as Sign ) as Sign

unsafe function Main( ) as Int32
	var small = to_lower( Letter.capital )
	std.io.println( "{} {}", small, small as Int32 )
	if flip( Sign.minus ) = Sign.plus then
		std.io.println( "{}", Sign.minus )
	endif
	return 0
endfunction
