' EXPECT: error has a fixed size; use an array whose size can change, Int32[]
function Main( args as String[] ) as Int32
	var a as Int32[const 3]
	a.append( 1 )
	return 0
endfunction
