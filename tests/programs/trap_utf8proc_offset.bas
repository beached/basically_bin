' EXPECT: trap
' FLAGS: --allow-reserved
' An offset outside the units is a precondition violation
function Main( ) as Int32
	var units = Char8[2]( 97 as Char8 )
	var cp as CodePoint
	return __utf8proc_iterate( units, 2, cp ) as Int32
endfunction
