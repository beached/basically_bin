' EXPECT: error std.refl.value stands for a value of a type without making one

function Main( args as String[] ) as Int32
	var x = std.refl.value( Int32 )
	return 0
endfunction
