' EXPECT: exit 0
' OUTPUT: 2024-12-02 05:42:04.123456789
' OUTPUT: 1970-01-01T00:00:00.123456789012345678Z 123456789012345678
' OUTPUT: 1970-01-01T00:00:10.123456789012345678Z 10123456789012345678
' OUTPUT: 2024-09-02T01:14:54.123456789012345678Z 1725239694123456789012345678
' OUTPUT: 1903-02-28T23:59:59.000000000000000001Z -2109283200999999999999999999
' OUTPUT: 30:00:00.000000000000000000 -504h 34560000000000000000000000
' OUTPUT: false 1677-09-21 00:12:43.145224192 true
' The timestamps of daw_json_link's test_json_date.cpp, read by
' std.time.parse_iso8601
import std.time

alias SysMilliseconds = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Milliseconds )
alias Attoseconds = std.time.BasicDuration( of Int64, std.Ratio( of 1, 1000000000000000000 ) )
alias WideAttoseconds = std.time.BasicDuration( of Int128, std.Ratio( of 1, 1000000000000000000 ) )

' Prints what does not give that many milliseconds since 1970
function Read( text as String, expected as Int64, ok as Boolean )
	var time = SysMilliseconds( )
	if std.time.parse_iso8601( text, time ).ok( ) <> ok or time.time_since_epoch( ).count( ) <> expected then
		std.io.println( "failed: {} {}", text, time.time_since_epoch( ).count( ) )
	endif
endfunction

function Main( ) as Int32
	Read( "2024-09-02T01:14:54Z", 1725239694000, true )
	Read( "1970-01-01T00:00:10.1234567890123456789Z", 10123, true )
	Read( "1970-01-01T00:00:10.123456789012345678Z", 10123, true )
	Read( "2024-09-02T01:14:54+00:00", 1725239694000, true )
	Read( "2024-09-02T01:14:54-00:00", 1725239694000, true )
	Read( "20240902T011454Z", 1725239694000, true )
	Read( "2024-09-02T01:14:54", 1725239694000, true )
	Read( "20240902T041454+03", 1725239694000, true )
	Read( "2024-09-02T04:14:54+03", 1725239694000, true )
	Read( "20240902T034454+0230", 1725239694000, true )
	Read( "2024-09-02T01:14Z", 1725239640000, true )
	Read( "20240902T0114Z", 1725239640000, true )
	Read( "2024-09-02T01:14:54,5Z", 1725239694500, true )
	Read( "2024-09-02T01:14:54.5Z", 1725239694500, true )
	Read( "2000-02-29T00:00:00Z", 951782400000, true )
	Read( "2024-06-30T00:00:00Z", 1719705600000, true )
	Read( "2023-11-25T13:14:15Z", 1700918055000, true )
	Read( "2023-01-02T03:04:05Z", 1672628645000, true )
	Read( "1900-02-29T00:00:00Z", 0, false )
	Read( "2024-06-31T00:00:00Z", 0, false )
	Read( "2024-09-31T00:00:00Z", 0, false )
	Read( "2024-11-31T00:00:00Z", 0, false )
	Read( "2024-09-02 01:14:54Z", 0, false )
	Read( "2024-09-02T01:14:54+5", 0, false )
	Read( "2024-09-02T01:14:54+02:3", 0, false )
	Read( "2024-09-02T01:14:54+02:60", 0, false )
	Read( "2024-09-02T01:14:54+02:30:00", 0, false )
	Read( "2024-09-02T01:14:54*05:00", 0, false )
	Read( "2024-09-02T01:14:54+25:00", 0, false )
	Read( "2024-09-02T01:14:54+0a:00", 0, false )
	Read( "2024x09x02T01:14:54Z", 0, false )
	Read( "2024-0902T01:14:54Z", 0, false )
	Read( "202409-02T01:14:54Z", 0, false )
	Read( "2024-09-02T011454Z", 0, false )
	Read( "20240902T01:14:54Z", 0, false )
	Read( "2024-09-02T01-14-54Z", 0, false )
	Read( "2024-09-02T01:1454Z", 0, false )
	Read( "2024-09-02T1:14:54Z", 0, false )
	Read( "2024-9-02T01:14:54Z", 0, false )
	Read( "2024-09-02T01:14:54.Z", 0, false )
	Read( "2024-09-02T01:14:54Zjunk", 0, false )
	Read( "20240902T011454+02:30", 0, false )
	Read( "2024-09-02T01:14:54+0230", 0, false )
	Read( "2024-09-02T01:14:54-0000", 0, false )
	Read( "2024-09-02T01:14:54+02:30", 1725230694000, true )
	Read( "2024-09-02T23:14:54-02:30", 1725327894000, true )
	Read( "2023-02-29T01:14:54Z", 0, false )
	Read( "2024-02-31T01:14:54Z", 0, false )
	Read( "2024-04-31T01:14:54Z", 0, false )
	Read( "2024-09-02T24:59:59Z", 0, false )
	Read( "2024-15-02T01:14:54Z", 0, false )
	Read( "2024--12-02T01:14:54Z", 0, false )
	Read( "2024-12-42T01:14:54Z", 0, false )
	Read( "2024-12--12T01:14:54Z", 0, false )
	Read( "2024-12-02T55:14:54Z", 0, false )
	Read( "2024-12-02Tb5:14:54Z", 0, false )
	Read( "2024-12-02T12:60:54Z", 0, false )
	Read( "2024-12-02T05:-42:54Z", 0, false )
	Read( "2024-12-02T05:42:04.1234567890Z", 1733118124123, true )
	Read( "1970-01-01T00:00:00.1234567890123456789Z", 123, true )
	Read( "1970-01-01T00:00:00.123456789012345678Z", 123, true )
	Read( "1970-01-01T00:00:00.001Z", 1, true )
	Read( "2024-12-02T12:59:61Z", 0, false )
	Read( "2024-12-02T05:42:b4Z", 0, false )
	' Digits past those of the unit are dropped
	var fine = std.time.TimePoint( )
	_ = std.time.parse_iso8601( "2024-12-02T05:42:04.1234567890Z", fine )
	std.io.println( "{}", fine )
	var atto = std.time.BasicTimePoint( of std.time.SystemClock, Attoseconds )( )
	_ = std.time.parse_iso8601( "1970-01-01T00:00:00.1234567890123456789Z", atto )
	std.io.println( "{:%FT%TZ} {}", atto, atto.time_since_epoch( ).count( ) )
	var wide = std.time.BasicTimePoint( of std.time.SystemClock, WideAttoseconds )( )
	_ = std.time.parse_iso8601( "1970-01-01T00:00:10.1234567890123456789Z", wide )
	std.io.println( "{:%FT%TZ} {}", wide, wide.time_since_epoch( ).count( ) )
	' A day of these is more than an Int64
	_ = std.time.parse_iso8601( "2024-09-02T01:14:54.123456789012345678Z", wide )
	std.io.println( "{:%FT%TZ} {}", wide, wide.time_since_epoch( ).count( ) )
	_ = std.time.parse_iso8601( "1903-02-28T23:59:59.000000000000000001Z", wide )
	std.io.println( "{:%FT%TZ} {}", wide, wide.time_since_epoch( ).count( ) )
	std.io.println( "{:%T} {} {}", WideAttoseconds( std.time.Hours( 30 ) ), WideAttoseconds( std.time.Weeks( -3 ) ).floor( std.time.Hours ), WideAttoseconds( std.time.Days( 400 ) ).count( ) )
	' An Int64 of these is less than 10 seconds, and of nanoseconds 292 years
	var first = std.time.TimePoint( )
	_ = std.time.parse_iso8601( "1677-09-21T00:12:43.145224192Z", first )
	std.io.println( "{} {} {}", std.time.parse_iso8601( "1970-01-01T00:00:10Z", atto ).ok( ), first, first.time_since_epoch( ).count( ) = -9223372036854775808 )
	return 0
endfunction
