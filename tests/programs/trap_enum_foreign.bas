' EXPECT: trap

enum Sign as Int32
	minus = -7
endenum

declare function flip lib "c" alias "abs" ( c as Sign ) as Sign

unsafe function Main( ) as Int32
	' C gives 7, which is not one of its values
	std.io.println( "{}", flip( Sign.minus ) )
	return 0
endfunction
