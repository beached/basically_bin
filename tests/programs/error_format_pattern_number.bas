' EXPECT: error {:%F} is for argument 0, whose type is Int64, but a % pattern is for dates, times and classes with a format( pattern )
' A number has no date
import std.calendar
import std.time

function Main( args as String[] ) as Int32
	std.io.println( "{:%F}", 5 )
	return 0
endfunction
