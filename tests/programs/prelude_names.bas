' EXPECT: exit 0
' OUTPUT: my swap
' OUTPUT: 1 2 3 2
' OUTPUT: 47
' A program's functions and CONSTs can have the names the prelude's code uses
const size = 5
const count = 3 as Int32
const text = "t"

function swap( _ as Int64 mutable, _ as Int64 mutable )
	std.io.println( "my swap" )
endfunction

function take( _ mutable )
	return 7
endfunction

function precondition_violation( )
	std.io.println( "mine" )
endfunction

function is_null( _ ) as Boolean
	return true
endfunction

function code_units( )
	return 1
endfunction

function Main( ) as Int32
	var a = 1
	var b = 2
	swap( a, b )
	var ns = { 3, 1, 2 }
	ns.sort( )
	std.io.println( "{} {} {} {}", ns[0], ns[1], ns[2], "日本".size( ) )
	var o = std.some( 4 )
	std.io.println( "{}{}", o.take( ), take( a ) )
	return 0
endfunction
