' EXPECT: error needs One( of Int32 ) but has One( of Int64 )
class One( of T )
	var x as T

	function F( ) as T
		return x
	endfunction
endclass

function Main( args as String[] ) as Int32
	var b as One( of Int32 )
	var c as One( of Int64 )
	b = c
	return 0
endfunction
