' EXPECT: error INTRINSIC "syscall" is not an LLVM intrinsic, whose names start with llvm.; the compiler's own intrinsics are for the prelude
declare function Call intrinsic "syscall" ( number as Int64 ) as Int64

function Main( args as String[] ) as Int32
	return 0
endfunction
