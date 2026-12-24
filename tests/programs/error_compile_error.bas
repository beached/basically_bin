' EXPECT: error 8 is not a power of 3
' std.compile_error, reached while working out a CONST, is a compile error with
' its message.  In a function made for a CONST parameter, it is at the call
function PowerOfThree( n as Int64 const ) as Int64
	if std.refl.can_evaluate( n ) then
		const checked = Check( n )
	endif
	return n
endfunction

function Check( n as Int64 ) as Boolean
	var k = n
	while k > 1 and k % 3 = 0
		k = k / 3
	wend
	if k <> 1 then
		std.compile_error( n as String + " is not a power of 3" )
	endif
	return true
endfunction

function Main( args as String[] ) as Int32
	return ( PowerOfThree( 9 ) + PowerOfThree( 8 ) ) as Int32
endfunction
