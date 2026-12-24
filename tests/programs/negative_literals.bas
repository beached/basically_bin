' EXPECT: exit 0
' FLAGS: -fwrapv
' The minimum of a signed type can be written as a literal, and floats negate
function Main( ) as Int32
	var small = Int8( -128 )
	var big = -9223372036854775808
	var f = -2.5
	if small <> -128 then
		return 1
	endif
	if big >= 0 then
		return 2
	endif
	if f * 2.0 <> -5.0 then
		return 3
	endif
	if -small <> small then
		' Negation wraps, so the minimum negates to itself
		return 4
	endif
	return 0
endfunction
