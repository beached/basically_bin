' EXPECT: error must have one type after widening, not Int64[] and String[]
' Rows have one type
function Main( args as String[] ) as Int32
	var a = { { 1 }, { "x" } }
	return 0
endfunction
