' This is a comment
rem comment again

function foo( i as Int32, x as Int32 ) as Int64
	var e = i ** x
	return e + i + x * -42
endfunction

function Main( ) as Int32
	var x = 2
	while x > 0
		x = x - 1
	wend
	var result = x
	FOR n = 0 TO 9
		result = foo( 2, 3 ) * result
	NEXT
	var n = 0
	while n < 9
		result = foo( 2, 3 ) * result
		n = n + 1
	wend
	return ( result + x * foo( 1, 2 ) * 2 ) as Int32
endfunction
