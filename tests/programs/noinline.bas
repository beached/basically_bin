' EXPECT: exit 0
' OUTPUT: 8 2 3 1
' OUTPUT: 15 1 36 1
alias opt = std.optimization

class Counter
	var n as Int64

	function Counter( )
		n = 1
	endfunction

	private noinline function secret( ) as Int64
		return n
	endfunction

	noinline operator []( k as Int64 ) as Int64
		return n + k
	endoperator

	function get( ) as Int64
		return secret( )
	endfunction
endclass

noinline operator + ( a as Counter, b as Counter ) as Int64
	return a.get( ) + b.get( ) + 1
endoperator

noinline function twice( x as Int64 ) as Int64
	return x * 2
endfunction

private noinline unsafe function hidden( x as Int64 ) as Int64
	return x
endfunction

function thrice( x as Int64 ) as Int64
	return x * 3
endfunction

noinline function one( _ ) as Int64
	return 1
endfunction

function Main( )
	var c = Counter( )
	std.io.println( "{} {} {} {}", twice( 4 ), c[1], c + c, one( 5 ) )
	var square = function( x as Int64 ) x * x
	var d = std.optimization.noinline( Counter( ) )
	std.io.println( "{} {} {} {}", std.optimization.noinline( thrice( 5 ) ), opt.noinline( d.get( ) ),
	                std.optimization.noinline( square( 6 ) ), std.optimization.noinline( one( 2 ) ) )
	_ = std.optimization.noinline( thrice( 1 ) )
endfunction
