' EXPECT: exit 120
function Factorial( n as Int32 ) as Int32
	if n <= 1 then
		return 1
	endif
	return n * Factorial( n - 1 )
endfunction

function Main( ) as Int32
	return Factorial( 5 )
endfunction
