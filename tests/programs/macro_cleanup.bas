' EXPECT: exit 0
' OUTPUT: body 10
' OUTPUT: free 11
' OUTPUT: free 10
' OUTPUT: after 1
' OUTPUT: free 21
' OUTPUT: free 20
' OUTPUT: after 2
' OUTPUT: free 31
' OUTPUT: free 30
' OUTPUT: caught
' OUTPUT: free 40
' OUTPUT: end
' What a macro declares is cleaned up when it ends, as a function's is
class Res
	var id = 0 as Int64

	function Res( n as Int64 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

macro work( n as Int64 ) as Int64
	var a = Res( n )
	var b = Res( n + 1 )
	if n = 20 then
		return 0
	endif
	if n = 30 then
		throw ErrorType( "bad" )
	endif
	std.io.println( "body {}", a.id )
	return b.id
endmacro

function Main( ) as Int32
	for i = 1 to 3
		_ = work( i * 10 )
		std.io.println( "after {}", i )
	next
	try
		_ = work( 30 )
	catch( _ )
		std.io.println( "caught" )
	endtry
	var f = macro( n as Int64 ) as Int64
		var r = Res( n )
		return r.id
	endmacro
	_ = f( 40 )
	std.io.println( "end" )
	return 0
endfunction
