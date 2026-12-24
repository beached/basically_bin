' EXPECT: trap
' A local time has no time zone
import std.calendar
import std.time

function Main( ) as Int32
	std.io.println( "{:%F %Z}", std.time.LocalDays( ) )
	return 0
endfunction
