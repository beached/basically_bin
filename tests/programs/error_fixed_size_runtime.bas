' EXPECT: error must be a constant the compiler can work out
function Main( args as String[] ) as Int32
	var n = 3
	var a as Int32[const n]
	return 0
endfunction
