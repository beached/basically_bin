' EXPECT: error Cannot combine Int64 + Float64
import std.time

function Main( args as String[] ) as Int32
	var some = std.time.Minutes( 90 )
	std.io.println( "{}", some + std.time.BasicDuration( of Float64, std.One )( 1.5 ) )
	return 0
endfunction
