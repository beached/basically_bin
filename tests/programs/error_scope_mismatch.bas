' EXPECT: error needs endscope first
function Main( ) as Int32
	scope
		var x = 1
		_ = x
	endif
	return 0
endfunction
