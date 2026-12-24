' EXPECT: trap
' NEXT evaluates a nonconstant step again, including after CONTINUE.
function Main( ) as Int32
	var increment = 1
	for i = 0 to 10 step increment
		if increment = 0 then
			return 1
		endif
		increment = 0
		continue
	next
	return 0
endfunction
