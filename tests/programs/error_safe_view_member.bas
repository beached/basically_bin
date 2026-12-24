' EXPECT: error A View or a value that holds one cannot be returned from a function
class Holder
	var v as View( of Int64[] )

	function Holder( view as View( of Int64[] ) )
		v = view
	endfunction
endclass

function Bad( a as Int64[] ) as Holder
	return Holder( a.view( ) )
endfunction

function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	_ = Bad( a )
	return 0
endfunction
