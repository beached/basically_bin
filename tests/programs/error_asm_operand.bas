' EXPECT: error An ASM operand is a number, Boolean, Char8, Byte or Handle, not a String
' Operands go in registers, so objects cannot be operands
unsafe function Main( args as String[] ) as Int32
	var text = "x"
	asm "nop" inputs( "r" = text )
	return 0
endfunction
