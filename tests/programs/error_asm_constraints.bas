' EXPECT: error An ASM statement's constraints "=r,=r,~{memory}" are not valid
' Two outputs need two variables
unsafe function Main( args as String[] ) as Int32
	var value = 0 as Int32
	asm "nop" outputs( value = "=r,=r" )
	return value
endfunction
