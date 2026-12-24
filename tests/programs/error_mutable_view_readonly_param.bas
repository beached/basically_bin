' EXPECT: error Cannot make a MutableView of read-only parameter a
function Bad( a as Int64[] )
	var mv = a.mutable_view( )
	mv[0] = 1
endfunction

function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	Bad( a )
	return 0
endfunction
