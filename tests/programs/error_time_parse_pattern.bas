' EXPECT: error The pattern "%F %K" of std.time.parse: %K is not one of the letters of a pattern
' A pattern known when compiling is checked then
import std.calendar
import std.time

function Main( args as String[] ) as Int32
	var date = std.calendar.YearMonthDay( )
	std.time.parse( "2024-02-29", "%F %K", date )
	return 0
endfunction
