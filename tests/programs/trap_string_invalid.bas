' EXPECT: trap
' Units that are not valid UTF-8 are a precondition violation
function Main( ) as Int32
	var s = String( { 97 as Char8, 255 as Char8 } )
	_ = s
	return 0
endfunction
