' EXPECT: exit 0
' OUTPUT: 2024-02-29 08:00:00 -0400 | 2024-02-29 08:00 -04:00 -0400
' OUTPUT: 2024-02-29 16:00:00
' OUTPUT: 2024-02-29 07:00:00 EST
' A zone of the program's own, and zones in tasks
import std.calendar
import std.task
import std.time
import std.time_zone

alias tz = std.time_zone

class OffsetZone
	private var hours = 0

	function OffsetZone( )
	endfunction

	function OffsetZone( hours as Int64 )
		self.hours = hours
	endfunction

	function name( ) as String
		return std.format( "{:+}", hours )
	endfunction

	function info( _ as std.time.SysSeconds ) as tz.ZoneInfo
		var result = tz.ZoneInfo( )
		result.first = std.time.SysSeconds( std.time.Seconds( -9223372036854775807 ) )
		result.last = std.time.SysSeconds( std.time.Seconds( 9223372036854775807 ) )
		result.offset = std.time.Hours( hours ) as std.time.Seconds
		result.abbreviation = std.format( "{:+03}00", hours )
		return result
	endfunction
endclass

function Main( ) as Int32
	var noon = std.calendar.YearMonthDay( 2024, 2, 29 ) as std.time.SysDays + std.time.Hours( 12 )
	var there = tz.zoned_time( OffsetZone( -4 ), noon )
	std.io.println( "{} | {:%F %R %Ez %Z}", there, there )
	std.io.println( "{}", tz.to_sys( OffsetZone( -4 ), std.calendar.YearMonthDay( 2024, 2, 29 ) as std.time.LocalDays + std.time.Hours( 12 ) ) )

	var ny = tz.locate_zone( "America/New_York" )
	var task = std.task.run( function( ) tz.zoned_time( ny, noon ) as String )
	std.io.println( "{}", std.task.wait( task ) )
	return 0
endfunction
