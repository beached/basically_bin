' EXPECT: exit 0
' OUTPUT: 0
' OUTPUT: 1
' OUTPUT: 2
' OUTPUT: false
' OUTPUT: true
' A function that never returns a value has no result, and can call itself
function Count( n as Int64 )
	if n > 0 then
		Count( n - 1 )
	endif
	std.io.println( n )
endfunction

function Ping( n as Int64 )
	if n < 0 then
		return
	endif
	Pong( n )
	std.io.println( n > 0 )
endfunction

function Pong( n as Int64 )
	Ping( n - 1 )
endfunction

function Main( ) as Int32
	Count( 2 )
	Ping( 1 )
	return 0
endfunction
