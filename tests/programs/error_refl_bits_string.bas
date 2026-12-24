' EXPECT: error std.refl.bits needs a number, Byte, Char8 or CodePoint type, not String
function Main( args as String[] ) as Int32
	return std.refl.bits( String ) as Int32
endfunction
