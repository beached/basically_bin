' EXPECT: error a.bas:3: error: In FUNCTION nosy.f: There is no FUNCTION helper
import nosy

function helper( ) as Int64
	return 1
endfunction

function Main( args as String[] ) as Int32
	std.io.println( nosy.f( ) )
	return 0
endfunction
