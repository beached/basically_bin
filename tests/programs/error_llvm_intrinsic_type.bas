' EXPECT: error the parameter text is a String.  An LLVM intrinsic takes numbers, Booleans, vectors and Handles
declare function Bad intrinsic "llvm.ctpop" ( text as String ) as UInt64

function Main( args as String[] ) as Int32
	return 0
endfunction
