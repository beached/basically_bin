' EXPECT: exit 7
' The division would trap if AND evaluated its right operand
function Main( ) as Int32
	var x = Int32( 0 )
	if x <> 0 and 10 / x > 1 then
		return 1
	endif
	if x = 0 or 10 / x > 1 then
		return 7
	endif
	return 2
endfunction
