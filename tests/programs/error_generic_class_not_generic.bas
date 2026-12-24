' EXPECT: error is not a generic CLASS
class One
	var x = 1
endclass

function Main( args as String[] ) as Int32
	var b as One( of Int32 )
	return 0
endfunction
