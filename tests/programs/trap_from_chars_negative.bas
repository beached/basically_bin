' EXPECT: trap
' A start outside the text is a precondition violation
function Main( ) as Int32
	var value = 0
	return std.numeric.from_chars( "12", value, -1 ).count as Int32
endfunction
