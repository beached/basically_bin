' EXPECT: trap
' A Char is made from a string of exactly one
function Main( ) as Int32
	var c = Char( "ab" )
	_ = c
	return 0
endfunction
