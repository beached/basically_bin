' EXPECT: trap
' C would see text that holds a U+0000 end early
declare function puts lib "c" ( text as CString ) as Int32

unsafe function Main( ) as Int32
	_ = puts( "a\0b" )
	return 0
endfunction
