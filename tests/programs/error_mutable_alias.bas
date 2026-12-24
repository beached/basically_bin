' EXPECT: error The same variable cannot be passed as MUTABLE more than once in a call
function Foo( f as Int64 mutable, e as Int64 mutable )
	f = 1
	e = 2
endfunction

function Main( ) as Int32
	var a = 0
	Foo( a, a )
	return 0
endfunction
