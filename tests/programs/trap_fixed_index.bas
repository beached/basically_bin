' EXPECT: trap
' An index worked out when the program runs is checked against its size then
function Main( args as String[] ) as Int32
	var a as Int32[const 3, 2]
	var i = args.size( ) + 1
	a[0, i] = 1
	return 0
endfunction
