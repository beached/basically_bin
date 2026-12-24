' EXPECT: exit 0
' OUTPUT: 1.5s 20ms 5us 7ns 0ns
' OUTPUT: 12.4ms 1.005s 999.999us -1.25s -3ns
' OUTPUT: 1.52s 1.48s 60ms 10ms 0.25
' OUTPUT: true false true true
' OUTPUT: true true true
' std.time: lengths of time, and a clock
import std.time

function Main( ) as Int32
	var long = std.time.seconds( 1.5 )
	var short = std.time.milliseconds( 20 )
	std.io.println( "{} {} {} {} {}", long, short, std.time.microseconds( 5 ), std.time.Duration( 7 ), std.time.Duration( ) )
	std.io.println( "{} {} {} {} {}", std.time.Duration( 12400000 ), std.time.milliseconds( 1005 ), std.time.Duration( 999999 ), std.time.seconds( -1.25 ), std.time.Duration( -3 ) )
	std.io.println( "{} {} {} {} {}", long + short, long - short, short * 3, short / 2, std.time.milliseconds( 250 ).seconds( ) )
	std.io.println( "{} {} {} {}", short < long, short = long, short <> long, std.time.seconds( 2 ) = std.time.milliseconds( 2000 ) )
	var start = std.time.now( )
	std.time.sleep( short )
	var took = std.time.now( ) - start
	std.io.println( "{} {} {}", took >= short, start + took > start, ( start + took ) - took = start )
	return 0
endfunction
