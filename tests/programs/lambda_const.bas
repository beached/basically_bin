' EXPECT: exit 0
' OUTPUT: 211.5true
' OUTPUT: 221.5true
' OUTPUT: 15
import std.task

' A lambda can use a local CONST, which it does not capture
const top = 4

function Main( ) as Int32
	const a = 5
	const b = 1.5
	const c = true
	const d = a * 2
	var n = 1
	var f = function( ) as String
		n = n + 1
		return ( n + a + top + d ) as String + b as String + c as String
	endfunction
	std.io.println( f( ) )
	var g = f
	std.io.println( g( ) )
	std.io.println( std.task.wait( std.task.run( function( ) a + d ) ) as String )
	return 0
endfunction
