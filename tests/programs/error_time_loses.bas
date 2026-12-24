' EXPECT: error needs __LosesNothing( R, P, Rep, Period )
import std.time

function Main( args as String[] ) as Int32
	var some = std.time.Minutes( 90 )
	std.io.println( "{}", some as std.time.Hours )
	return 0
endfunction
