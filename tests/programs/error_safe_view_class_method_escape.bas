' EXPECT: error View p cannot refer to b, which ends before it
class Parser
	var input as View( of String )

	function Parser( v as View( of String ) )
		input = v
	endfunction

	function reset( v as View( of String ) )
		input = v
	endfunction
endclass

function Main( ) as Int32
	var a = "hello"
	var p = Parser( a.view( ) )
	scope
		var b = "inner"
		p.reset( b.view( ) )
	endscope
	std.io.println( "{}", p.input[0] )
	return 0
endfunction
