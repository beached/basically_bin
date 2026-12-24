' EXPECT: error CLASS std.Ratio needs Den > 0, which is FALSE for Num = 1, Den = 0
import std.time

function Main( args as String[] ) as Int32
	var some = std.time.Minutes( 90 )
	var x as std.time.BasicDuration( of Int64, std.Ratio( of 1, 0 ) )
	return 0
endfunction
