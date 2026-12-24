' EXPECT: error Source must be UTF-8, which the byte FF here is not part of
' Even in a comment
function Main( args as String[] ) as Int32
	' ÿ
	return 0
endfunction
