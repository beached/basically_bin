' EXPECT: error ASM text knows the escapes \n, \t, \" and \\, not \q
unsafe function Main( args as String[] ) as Int32
	asm "nop\q"
	return 0
endfunction
