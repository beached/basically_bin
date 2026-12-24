' EXPECT: error "avx3" is not a feature of any CPU LLVM knows
function Main( args as String[] ) as Int32
	if std.target.has( "avx3" ) then
		return 1
	endif
	return 0
endfunction
