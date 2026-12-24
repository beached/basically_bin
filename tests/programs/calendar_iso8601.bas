' EXPECT: exit 0
' OUTPUT: 2018-01-02 01:02:03 +90min 2018-01-01 23:32:03
' OUTPUT: 2018-01-02 true 2018-01-02 01:02:03.123456789
' OUTPUT: false false
' std.time.parse_iso8601: dates and times as ISO 8601 writes them
import std.calendar
import std.time

alias cal = std.calendar

alias SysMilliseconds = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Milliseconds )

' Prints what is not read as expected.  Without a time, nothing is changed
function Read( text as String, expected as SysMilliseconds, ok as Boolean )
	var value = SysMilliseconds( )
	var other = SysMilliseconds( )
	var result = std.time.parse_iso8601( text, value )
	if result.ok( ) <> ok or value <> expected or std.time.parse_iso8601( text.code_units( ), other ).ok( ) <> ok or other <> expected then
		std.io.println( "failed: {} {} {}", text, result.ok( ), value )
	endif
endfunction

function Main( ) as Int32
	var nothing = SysMilliseconds( )
	Read( "2018-01-02T01:02:03.343Z", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 3723343 ), true )
	Read( "2018-01-02T01:02:03.343+0000", nothing, false )
	Read( "2018-01-02T01:02:03.343+00:00", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 3723343 ), true )
	Read( "20180102T010203.343Z", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 3723343 ), true )
	Read( "20180102T010203.343+0100", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 123343 ), true )
	Read( "20180102T010203.343+01:00", nothing, false )
	Read( "2018-01-02T01:14:00-02:30", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 13440000 ), true )
	Read( "2018-01-02T01:14:00+02:30", cal.YearMonthDay( 2018, 1, 1 ) as std.time.SysDays + std.time.Milliseconds( 81840000 ), true )
	Read( "2018-01-02T01:14+02", cal.YearMonthDay( 2018, 1, 1 ) as std.time.SysDays + std.time.Milliseconds( 83640000 ), true )
	Read( "2018-01-02T01:14:00", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 4440000 ), true )
	Read( "20180102T0114", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 4440000 ), true )
	Read( "2018-01-02T24:00", cal.YearMonthDay( 2018, 1, 3 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "2018-01-02T24:00:00.0Z", cal.YearMonthDay( 2018, 1, 3 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "2018-01-02T24:00:00.1Z", nothing, false )
	Read( "2018-01-02T24:01", nothing, false )
	Read( "2016-12-31T23:59:60Z", cal.YearMonthDay( 2017, 1, 1 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "2016-12-31T23:59:61Z", nothing, false )
	Read( "2018-01-02T01:02:03,5Z", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 3723500 ), true )
	Read( "2018-01-02T01:02:03.3439999999999999999999Z", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 3723343 ), true )
	Read( "2018-01-02", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "20180102", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "+2018-01-02", cal.YearMonthDay( 2018, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "-0001-01-02T00:00Z", cal.YearMonthDay( -1, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "+12023-01-02", cal.YearMonthDay( 12023, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "+120230102", cal.YearMonthDay( 12023, 1, 2 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "12023-01-02", nothing, false )
	Read( "+40000-01-01", nothing, false )
	Read( "218-01-02", nothing, false )
	Read( "+218-01-02", nothing, false )
	Read( "2018-13-02", nothing, false )
	Read( "2018-00-02", nothing, false )
	Read( "2018-02-29", nothing, false )
	Read( "2020-02-29", cal.YearMonthDay( 2020, 2, 29 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true )
	Read( "2018-04-31", nothing, false )
	Read( "2018-01-00", nothing, false )
	Read( "2018-1-2", nothing, false )
	Read( "2018-0102", nothing, false )
	Read( "2018-01-02T", nothing, false )
	Read( "2018-01-02T01", nothing, false )
	Read( "2018-01-02T0102", nothing, false )
	Read( "20180102T01:02", nothing, false )
	Read( "2018-01-02T25:00", nothing, false )
	Read( "2018-01-02T01:60", nothing, false )
	Read( "2018-01-02T01:02:", nothing, false )
	Read( "2018-01-02T01:02:03.", nothing, false )
	Read( "2018-01-02T01:02:03.Z", nothing, false )
	Read( "2018-01-02T01:02:03X", nothing, false )
	Read( "2018-01-02T01:02:03ZZ", nothing, false )
	Read( "2018-01-02T01:02:03+1", nothing, false )
	Read( "2018-01-02T01:02:03+01:", nothing, false )
	Read( "2018-01-02T01:02:03+01:60", nothing, false )
	Read( "2018-01-02T01:02:03+25", nothing, false )
	Read( "2018-01-02 01:02:03", nothing, false )
	Read( "2018-01-02t01:02:03z", nothing, false )
	Read( "", nothing, false )
	Read( "T", nothing, false )
	Read( "T01:02", nothing, false )
	Read( "-", nothing, false )
	Read( "2018-01-02T-1:02", nothing, false )
	Read( "2018-01-+2", nothing, false )
	Read( "99999999999999999999-01-01", nothing, false )
	Read( "+99999999999999999999-01-01", nothing, false )
	Read( "é018-01-02", nothing, false )
	' A local time keeps the time as written, and the offset is in the result
	var local = std.time.LocalSeconds( )
	var system = std.time.SysSeconds( )
	var offset = std.time.parse_iso8601( "2018-01-02T01:02:03+01:30", local ).offset( )
	_ = std.time.parse_iso8601( "2018-01-02T01:02:03+01:30", system )
	std.io.println( "{} +{} {}", local, offset, system )
	var date = cal.YearMonthDay( )
	var fine = std.time.TimePoint( )
	std.io.println( "{} {} {}", ReadDate( date ), date.ok( ), ReadFine( fine ) )
	' More than Int64 nanoseconds reach, and a date that a Year does not have
	std.io.println( "{} {}", std.time.parse_iso8601( "3018-01-02", fine ).ok( ), std.time.parse_iso8601( "+32768-01-02", date ).ok( ) )
	return 0
endfunction

function ReadDate( date as cal.YearMonthDay mutable ) as cal.YearMonthDay
	_ = std.time.parse_iso8601( "20180102", date )
	return date
endfunction

function ReadFine( time as std.time.TimePoint mutable ) as std.time.TimePoint
	_ = std.time.parse_iso8601( "2018-01-02T01:02:03.123456789Z", time )
	return time
endfunction
