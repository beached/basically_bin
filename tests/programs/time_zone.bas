' EXPECT: exit 0
' OUTPUT: 1970-01-01 00:00:00 UTC Etc/UTC
' OUTPUT: 1969-12-31 19:00:00 EST America/New_York
' OUTPUT: 2017-07-05 00:00:00 EDT
' OUTPUT: 2017-03-12 02:15:00 never happens in America/New_York: clocks go from EST to EDT
' OUTPUT: 2017-11-05 01:15:00 happens twice in America/New_York: in EDT and in EST
' OUTPUT: 2017-07-05 06:15:00 | 2017-03-12 07:00:00 | 2017-11-05 05:15:00
' OUTPUT: 2017-07-05 06:15:00 | 2017-03-12 07:00:00 | 2017-11-05 06:15:00
' OUTPUT: once once
' OUTPUT: once once
' OUTPUT: 2017-07-05 23:07:09 EDT | 2017-07-05 23:07:09 | 2017-07-06 03:07:09
' OUTPUT: 2017-03-12 07:00:00 2017-11-05 06:00:00 -14400s true EDT
' OUTPUT: true
' OUTPUT: true false
' OUTPUT: false false
' OUTPUT: 2017-07-05 23:07:09.250 EDT 2017-07-06 08:37:09.250 IST
' OUTPUT: 2017-07-05 23:07:09.250 -0400 -04:00 EDT [   23:07]
' OUTPUT: +0530 +05:30
' OUTPUT: never
' OUTPUT: 2017-01-01 11:00:00 +11 2017-07-01 10:30:00 +1030
' OUTPUT: 1799-12-31 19:03:58 LMT
' OUTPUT: 2499-12-31 19:00:00 EST 2500-06-30 20:00:00 EDT
' OUTPUT: There is no time zone Nowhere/Land
' OUTPUT: There is no time zone 
' OUTPUT: There is no time zone ../zoneinfo/UTC
' OUTPUT: There is no time zone America
' OUTPUT: true false
' Time zones
' From the tests of https://github.com/HowardHinnant/date
'
' The MIT License (MIT)
'
' Copyright (c) 2015, 2016 Howard Hinnant
'
' Permission is hereby granted, free of charge, to any person obtaining a copy
' of this software and associated documentation files (the "Software"), to deal
' in the Software without restriction, including without limitation the rights
' to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
' copies of the Software, and to permit persons to whom the Software is
' furnished to do so, subject to the following conditions:
'
' The above copyright notice and this permission notice shall be included in all
' copies or substantial portions of the Software.
'
' THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
' IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
' FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
' AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
' LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
' OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
' SOFTWARE.
import std.calendar
import std.time
import std.time_zone

alias cal = std.calendar
alias tz = std.time_zone
alias SysMilliseconds = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Milliseconds )

function At( hour as Int64, minute as Int64, second as Int64 = 0 ) as std.time.Seconds
	return std.time.Hours( hour ) + std.time.Minutes( minute ) + std.time.Seconds( second )
endfunction

function Sys( year as Int32, month as Int32, day as Int32 ) as std.time.SysDays
	return cal.YearMonthDay( year, month, day ) as std.time.SysDays
endfunction

function Local( year as Int32, month as Int32, day as Int32 ) as std.time.LocalDays
	return cal.YearMonthDay( year, month, day ) as std.time.LocalDays
endfunction

function Problem( zone as tz.TimeZone, time as std.time.LocalSeconds ) as String
	try
		return tz.zoned_time( zone, time ) as String
	catch( e as ErrorType )
		return e.message( )
	endtry
endfunction

function Main( ) as Int32
	var utc as tz.ZonedSeconds
	std.io.println( "{} {}", utc, utc.zone( ) )
	var ny = tz.locate_zone( "America/New_York" )
	std.io.println( "{} {}", tz.ZonedSeconds( ny ), ny.name( ) )

	' Local times that happen once, never and twice
	std.io.println( "{}", tz.zoned_time( ny, Local( 2017, 7, 5 ) ) )
	std.io.println( "{}", Problem( ny, Local( 2017, 3, 12 ) + At( 2, 15 ) ) )
	std.io.println( "{}", Problem( ny, Local( 2017, 11, 5 ) + At( 1, 15 ) ) )
	foreach choose in { tz.Choose.earliest, tz.Choose.latest }
		std.io.println( "{} | {} | {}", tz.zoned_time( ny, Local( 2017, 7, 5 ) + At( 2, 15 ), choose ).sys_time( ), tz.zoned_time( ny, Local( 2017, 3, 12 ) + At( 2, 15 ), choose ).sys_time( ), tz.zoned_time( ny, Local( 2017, 11, 5 ) + At( 1, 15 ), choose ).sys_time( ) )
	next
	' The ends of both are outside
	std.io.println( "{} {}", ny.local_info( Local( 2017, 3, 12 ) + At( 1, 59, 59 ) ).kind, ny.local_info( Local( 2017, 3, 12 ) + At( 3, 0 ) ).kind )
	std.io.println( "{} {}", ny.local_info( Local( 2017, 11, 5 ) + At( 0, 59, 59 ) ).kind, ny.local_info( Local( 2017, 11, 5 ) + At( 2, 0 ) ).kind )

	var zoned = tz.zoned_time( ny, Sys( 2017, 7, 6 ) + At( 3, 7, 9 ) )
	var info = zoned.info( )
	std.io.println( "{} | {} | {}", zoned, zoned.local_time( ), zoned.sys_time( ) )
	std.io.println( "{} {} {} {} {}", info.first, info.last, info.offset, info.is_daylight, info.abbreviation )
	std.io.println( "{}", zoned as std.time.LocalSeconds = Local( 2017, 7, 5 ) + At( 23, 7, 9 ) )
	std.io.println( "{} {}", zoned = zoned, zoned = tz.zoned_time( ny, Sys( 2017, 7, 6 ) + At( 3, 7, 10 ) ) )
	std.io.println( "{} {}", zoned <> zoned, ny = utc.zone( ) )

	' Smaller units are kept, and larger ones become seconds
	var exact = tz.zoned_time( ny, SysMilliseconds( std.time.Milliseconds( 1499310429250 ) ) )
	std.io.println( "{} {}", exact, exact.to_zone( tz.locate_zone( "Asia/Kolkata" ) ) )
	std.io.println( "{:%F %T %z %Ez %Z} [{:>8%H:%M}]", exact, exact )
	std.io.println( "{:%z %Ez}", tz.zoned_time( tz.locate_zone( "Asia/Kolkata" ), Sys( 2017, 7, 6 ) ), utc )

	' A day that was skipped, half an hour of daylight saving, and before zones
	std.io.println( "{}", tz.locate_zone( "Pacific/Apia" ).local_info( Local( 2011, 12, 30 ) + At( 12, 0 ) ).kind )
	var lord_howe = tz.locate_zone( "Australia/Lord_Howe" )
	std.io.println( "{} {}", tz.zoned_time( lord_howe, Sys( 2017, 1, 1 ) ), tz.zoned_time( lord_howe, Sys( 2017, 7, 1 ) ) )
	std.io.println( "{}", tz.zoned_time( ny, Sys( 1800, 1, 1 ) ) )
	' After what the database lists
	std.io.println( "{} {}", tz.zoned_time( ny, Sys( 2500, 1, 1 ) ), tz.zoned_time( ny, Sys( 2500, 7, 1 ) ) )

	foreach name in { "Nowhere/Land", "", "../zoneinfo/UTC", "America" }
		try
			std.io.println( "{}", tz.locate_zone( name ) )
		catch( e as ErrorType )
			std.io.println( e.message( ) )
		endtry
	next
	var names = tz.zone_names( )
	std.io.println( "{} {}", names.contains( "Europe/Paris" ), names.contains( "posix/Europe/Paris" ) )
	return 0
endfunction
