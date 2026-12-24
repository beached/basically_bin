' EXPECT: error Argument 2 of LeadingZeros must be a constant, as LLVM needs its value when compiling
declare function LeadingZeros intrinsic "llvm.ctlz" ( value as UInt32, zero_is_poison as Boolean ) as UInt32

unsafe function Main( args as String[] ) as Int32
	var flag = FALSE
	return LeadingZeros( 1, flag ) as Int32
endfunction
