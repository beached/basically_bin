' EXPECT: error the spec of the {} at unit 1 is not one.  Specs are [[fill]align][+][#][0][width][.precision][type] or [[fill]align][width]%pattern, and {{ is a {
' A spec that is not one is a precondition violation, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{:z}", 5 )
	return 0
endfunction
