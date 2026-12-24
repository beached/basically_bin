' EXPECT: error std.optimization.noinline needs a call of a function
function Main( )
	_ = std.optimization.noinline( Int64( 1 ) )
endfunction
