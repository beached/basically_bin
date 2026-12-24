' EXPECT: error a % pattern is for dates, times and classes with a format( pattern )
' An Instant is only for comparing with others, so it has no date
import std.calendar
import std.time

function Main( args as String[] ) as Int32
	std.io.println( "{:%F}", std.time.now( ) )
	return 0
endfunction
