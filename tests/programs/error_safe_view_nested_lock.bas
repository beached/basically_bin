' EXPECT: error Cannot change a while view v1 is active
function Main( ) as Int32
	var a = { 1, 2, 3, 4 } as Int64[]
	scope
		var v1 = a.view( 0, 2 )
		scope
			var v2 = a.view( 2, 2 )
			_ = v2[0]
		endscope
		' v2 is gone, but outer v1 is still active so a must remain locked
		a.append( 5 )
		std.io.println( "{}", v1[0] )
	endscope
	return 0
endfunction
