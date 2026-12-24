' EXPECT: error A name cannot start with U+0301
' A combining mark can only come after something
function Main( args as String[] ) as Int32
	var ́x = 1
	return 0
endfunction
