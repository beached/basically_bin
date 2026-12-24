' EXPECT: exit 0
' OUTPUT: -42 -1.25 -inf
' A minus sign before a number is part of the literal, so AS converts the
' negative value
function Main( ) as Int32
	std.io.println( "{} {} {}", -42, -1.25, -inf )
	var a = -128 as Int8
	var b = -9223372036854775808
	var c = -&H80 as Int8
	if a as Int64 <> -128 or b + 1 <> -9223372036854775807 or c <> a then
		return 1
	endif
	' ** binds tighter than negation, and binary minus is unchanged
	if -2 ** 2 <> -4 or 5 -3 <> 2 or 5 - -3 <> 8 or ( -2 ) ** 2 <> 4 then
		return 2
	endif
	var zero = -0.0
	if zero as String <> "-0.0" then
		return 3
	endif
	return 0
endfunction
