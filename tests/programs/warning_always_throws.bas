' EXPECT: exit 1
' WARNING: warning_always_throws.bas:6: warning: the program always ends with an error that nothing catches: std.TracedError
' FLAGS: -O2
function Foo( v as Int32 const ) as Int32
	if v = 0 then
		throw std.TracedError( "Division by zero" )
	endif
	return 42 / v
endfunction

function Main( ) as Int32
	return Foo( 0 )
endfunction
