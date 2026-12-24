' EXPECT: exit 0
' FLAGS: -fwrapv
' Unary minus flips the sign of floats, even of 0.0, and wraps integers
function Main( ) as Int32
	var zero = 0.0
	var negative = -zero
	if negative as String <> "-0.0" or ( -negative ) as String <> "0.0" then
		return 1
	endif
	var f = 2.5 as Float32
	if -f <> -2.5 as Float32 then
		return 2
	endif
	var small = -9223372036854775807 - 1
	var n = 7 as Int8
	var u = 1 as UInt8
	if -small <> small or -n <> -7 as Int8 or -u <> 255 as UInt8 then
		return 3
	endif
	return 0
endfunction
