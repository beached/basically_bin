' EXPECT: exit 0
' OUTPUT: one
' OUTPUT: two
' OUTPUT: three
' OUTPUT: 
' OUTPUT: café 😀
' OUTPUT: x=y
function Main( ) as Int32
	std.io.println( "one\ntwo" )
	var text = "thr"
	text.append( "ee" )
	std.io.println( text )
	std.io.println( "" )
	std.io.println( "café 😀" )
	std.io.println( "x={}", Char( "y" ) )
	return 0
endfunction
