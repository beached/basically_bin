' EXPECT: exit 0
' OUTPUT: 20000 times
' Times written with a pattern and read back with it are the same
import std.calendar
import std.time

alias SysMilliseconds = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Milliseconds )

function Same( time as SysMilliseconds, pattern as String const ) as Boolean
	var text = time.format( pattern )
	var back = SysMilliseconds( )
	var result = std.time.parse( text, pattern, back )
	if not result.ok( ) or back <> time or result.count( ) <> text.size( ) then
		std.io.println( "failed: {} as {} is {}", time, text, back )
		return false
	endif
	return true
endfunction

function Main( ) as Int32
	' Every 17 days or so from 1590, at different times of the day
	var first = std.calendar.YearMonthDay( 1590, 1, 1 ) as std.time.SysDays
	var count = 0
	for n = 0 to 20000
		var time = first + std.time.Milliseconds( n * 1480333777 / 4 )
		var iso = SysMilliseconds( )
		var whole = std.time.SysSeconds( time.floor( std.time.Seconds ) )
		var text = whole.format( "%c" )
		var whole_back = std.time.SysSeconds( )
		var good = Same( time, "%F %T" ) and Same( time, "%A, %d %B %Y %I:%M:%S %p %z" ) and Same( time, "%G-W%V-%u %H.%M.%S" ) and Same( time, "%Y %j %R:%S" ) and Same( time, "%C%y %U %a %T" ) and Same( time, "%Y %W %w %T" )
		good = good and std.time.parse_iso8601( time.format( "%FT%TZ" ), iso ).ok( ) and iso = time
		good = good and std.time.parse( text, "%c", whole_back ).ok( ) and whole_back = whole
		if good then
			count = count + 1
		endif
	next
	std.io.println( "{} times", count )
	return 0
endfunction
