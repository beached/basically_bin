' EXPECT: exit 7
' WARNING: In FUNCTION Spin: This return comes after a loop that never ends and can never run
' Loops that are left only by RETURN, or whose BREAK is behind a condition
' that is always false, never end.  WHILE with a condition that is not
' constant can end
function Spin( n as Int32 ) as Int32
	var i = n
	loop
		i = i + 1
		if i = 7 then
			return i
		endif
		if false then
			break
		endif
	endloop
	return 0
endfunction

function Ends( n as Int32 ) as Int32
	var i = n
	while i < 7
		i = i + 1
	wend
	return i
endfunction

function Main( ) as Int32
	if Ends( 0 ) <> 7 then
		return 1
	endif
	return Spin( 0 )
endfunction
