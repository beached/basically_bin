' EXPECT: trap
' A FOREACH element acts like group[N], so using it after the group shrinks
' past it is out of range
function Main( ) as Int32
	var a = {1, 2, 3}
	foreach x in a
		a.clear( )
		x = 5
	next
	return 0
endfunction
