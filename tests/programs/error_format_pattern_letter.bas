' EXPECT: error {:%K} is for argument 0, whose type is std.calendar.Month, but %K is not one of the letters of a pattern
' There is no %K
import std.calendar
import std.time

function Main( args as String[] ) as Int32
	std.io.println( "{:%K}", std.calendar.May )
	return 0
endfunction
