' EXPECT: error {:%F %H} is for argument 0, whose type is std.calendar.YearMonthDay, but it has nothing for %H to show
' A date has no hours
import std.calendar
import std.time

function Main( args as String[] ) as Int32
	std.io.println( "{:%F %H}", std.calendar.YearMonthDay( 2024, 2, 29 ) )
	return 0
endfunction
