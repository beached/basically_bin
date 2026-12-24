' EXPECT: error f is both a variable and a FUNCTION
class A
	operator ()( ) as Int64
		return 1
	endoperator
endclass

function f( ) as Int64
	return 2
endfunction

function Main( args as String[] ) as Int32
	var f = A( )
	return f( ) as Int32
endfunction
