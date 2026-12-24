' EXPECT: trap
' WARNING: the program always stops at a precondition violation: Pre( i = 0 ) failed in Foo: message
' FLAGS: -O2
' MESSAGE: Pre( i = 0 ) failed in Foo: message
function Foo( i as Int32 ) as Int32
	Pre( i = 0, "message" )
	return 42 / i
endfunction

function Main( args as String[] ) as Int32
	return Foo( args.size( ) as Int32 )
endfunction
