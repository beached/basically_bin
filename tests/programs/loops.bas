' EXPECT: exit 30
function Main( ) as Int32
	var n = Int32( 0 )
	while n < 10
		n = n + 1
	wend
	repeat
		n = n + 2
	until n >= 20
	loop
		n = n + 5
		if n >= 30 then
			break
		endif
	endloop
	return n
endfunction
