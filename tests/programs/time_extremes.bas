' EXPECT: exit 0
' OUTPUT: 1677-09-21 00:12:43.145224192 | 1677-09-21 00:12:43.145224192 | Tue 264 00:12 | 1677-09-21T00:12:43.145224192Z
' OUTPUT: 1677-09-21 00:12:43 -9223372036.854s
' OUTPUT: 1677-09-21 00:12:43.145224193 | 1677-09-21 00:12:43.145224193 | Tue 264 00:12 | 1677-09-21T00:12:43.145224193Z
' OUTPUT: 1677-09-21 00:12:43 -9223372036.854s
' OUTPUT: 1969-12-31 23:59:59.999999999 | 1969-12-31 23:59:59.999999999 | Wed 365 23:59 | 1969-12-31T23:59:59.999999999Z
' OUTPUT: 1969-12-31 23:59:59 -1ns
' OUTPUT: 1970-01-01 00:00:00.000000000 | 1970-01-01 00:00:00.000000000 | Thu 001 00:00 | 1970-01-01T00:00:00.000000000Z
' OUTPUT: 1970-01-01 00:00:00 0ns
' OUTPUT: 2262-04-11 23:47:16.854775807 | 2262-04-11 23:47:16.854775807 | Fri 101 23:47 | 2262-04-11T23:47:16.854775807Z
' OUTPUT: 2262-04-11 23:47:16 9223372036.854s
' OUTPUT: 9223372036.854s -9223372036.854s
' OUTPUT: true -106752d
' The first and last times that fit in an Int64 of nanoseconds.  The first is in
' the middle of a day whose start does not fit
import std.time
import std.calendar

function Show( count as Int64 )
	var t = std.time.TimePoint( std.time.Nanoseconds( count ) )
	std.io.println( "{} | {:%F %T} | {:%a %j %H:%M} | {:%FT%TZ}", t, t, t, t )
	std.io.println( "{} {}", t.floor( std.time.Seconds ), t.time_since_epoch( ) )
endfunction

function Main( ) as Int32
	Show( Int64.Min )
	Show( Int64.Min + 1 )
	Show( -1 )
	Show( 0 )
	Show( Int64.Max )
	std.io.println( "{} {}", std.time.Nanoseconds( Int64.Max ), std.time.Nanoseconds( Int64.Min + 1 ) )
	std.io.println( "{} {}", std.time.TimePoint( std.time.Nanoseconds( Int64.Min ) ) < std.time.TimePoint( ), std.time.Nanoseconds( Int64.Min ).floor( std.time.Days ) )
	return 0
endfunction
