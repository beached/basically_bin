' EXPECT: exit 0
' OUTPUT: 1997-12-12 00:00:00 1997-12-12 00:00:31 1997-12-12 00:00:12
' OUTPUT: true true true true true true true true
' OUTPUT: -1000 days: true true true true true true
' OUTPUT: 2016-12-31 23:59:60 true 27
' OUTPUT: 2016-12-31 23:59:60.250 2016-12-31 23:59:59.999
' OUTPUT: 2017-01-01 00:00:36 TAI | 2017-01-01 00:00:17 GPS | +0000 UTC
' OUTPUT: 2s 1s
' OUTPUT: 1970-01-01 00:00:00 1958-01-01 00:00:00 1980-01-06 00:00:00
' OUTPUT: true 1577836827
' OUTPUT: true 330 true
' OUTPUT: true 2016-12-31 23:59:60 true
' OUTPUT: true -300 2016-12-31 23:59:60
' OUTPUT: false false true false
' OUTPUT: true 2020-01-01 00:00:00 true 2020-01-01 00:00:00
' OUTPUT: 1972-07-01 00:00:00 1s true
' OUTPUT: false false true
' OUTPUT: true true true true true
' OUTPUT: 1970-01-01 00:00:00 1970-01-01 00:00:00 1957-12-31 23:59:50 1980-01-06 00:00:00
' OUTPUT: true true true true
' OUTPUT: 0d 12h 1000d
' OUTPUT: false false
' The clocks that count leap seconds
' From the tests of https://github.com/HowardHinnant/date
'
' The MIT License (MIT)
'
' Copyright (c) 2017, 2018 Tomasz Kamiński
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

alias t = std.time
alias cal = std.calendar

' Counts from 1972-09-27, and knows only the SystemClock
class MilClock
	function to_sys( of D )( time as t.BasicTimePoint( of MilClock, D ) ) as t.BasicTimePoint( of t.SystemClock, D )
		return t.BasicTimePoint( of t.SystemClock, D )( time.time_since_epoch( ) + t.Days( 1000 ).cast( D ) )
	endfunction

	function from_sys( of D )( time as t.BasicTimePoint( of t.SystemClock, D ) ) as t.BasicTimePoint( of MilClock, D )
		return t.BasicTimePoint( of MilClock, D )( time.time_since_epoch( ) - t.Days( 1000 ).cast( D ) )
	endfunction
endclass

class Unrelated
endclass

' The same as MilClock, as it is always as far from the SystemClock
class EpochClock
	const epoch = t.SysDays( t.Days( 1000 ) )
endclass

' An epoch that is not a time of the SystemClock says nothing
class OddClock
	const epoch = 1000
endclass

function EpochIsZero( Clock as Type const ) as Boolean
	return t.clock_cast( t.BasicTimePoint( of Clock, t.Seconds )( ), t.SystemClock ) = Clock.epoch
endfunction

function Casts( of Clock, D )( time as t.BasicTimePoint( of Clock, D ), Dest as Type const ) as Boolean
	return std.refl.valid( t.clock_cast( time, Dest ) )
endfunction

function Main( ) as Int32
	var sys = cal.YearMonthDay( 1997, 12, 12 ) as t.SysDays as t.SysSeconds
	var utc = t.clock_cast( sys, t.UtcClock )
	var tai = t.clock_cast( utc, t.TaiClock )
	var gps = t.clock_cast( utc, t.GpsClock )
	std.io.println( "{} {} {}", utc, tai, gps )
	std.io.println( "{} {} {} {} {} {} {} {}", t.clock_cast( utc, t.SystemClock ) = sys, t.clock_cast( tai, t.UtcClock ) = utc, t.clock_cast( sys, t.TaiClock ) = tai, t.clock_cast( tai, t.SystemClock ) = sys, t.clock_cast( gps, t.UtcClock ) = utc, t.clock_cast( gps, t.SystemClock ) = sys, t.clock_cast( tai, t.GpsClock ) = gps, t.clock_cast( gps, t.TaiClock ) = tai )

	' A clock of the program's own, by way of the SystemClock
	var mil = t.clock_cast( sys, MilClock )
	std.io.println( "-1000 days: {} {} {} {} {} {}", mil.time_since_epoch( ) + t.Days( 1000 ) = sys.time_since_epoch( ), t.clock_cast( mil, MilClock ) = mil, t.clock_cast( utc, MilClock ) = mil and t.clock_cast( mil, t.UtcClock ) = utc, t.clock_cast( mil, t.TaiClock ) = tai and t.clock_cast( tai, MilClock ) = mil, t.clock_cast( mil, t.GpsClock ) = gps and t.clock_cast( gps, MilClock ) = mil, t.clock_cast( mil, t.SystemClock ) = sys )

	' In the last leap second there was
	var new_year = cal.YearMonthDay( 2017, 1, 1 ) as t.SysDays as t.SysSeconds
	var leap = t.clock_cast( new_year, t.UtcClock ) - t.Seconds( 1 )
	var info = t.leap_second_info( leap )
	std.io.println( "{} {} {}", leap, info.is_leap_second, info.elapsed.count( ) )
	std.io.println( "{} {}", leap + t.Milliseconds( 250 ), t.clock_cast( leap + t.Milliseconds( 250 ), t.SystemClock ) )
	std.io.println( "{:%F %T %Z} | {:%F %T %Z} | {:%z %Z}", t.clock_cast( leap, t.TaiClock ), t.clock_cast( leap, t.GpsClock ), leap )
	' How long from a second before midnight to midnight
	std.io.println( "{} {}", t.clock_cast( new_year, t.UtcClock ) - t.clock_cast( new_year - t.Seconds( 1 ), t.UtcClock ), new_year - ( new_year - t.Seconds( 1 ) ) )
	std.io.println( "{} {} {}", t.UtcSeconds( ), t.TaiSeconds( ), t.GpsSeconds( ) )

	' Reading them
	var read as t.UtcSeconds
	std.io.println( "{} {}", t.parse( "2020-01-01 00:00:00", "%F %T", read ).ok( ), read.time_since_epoch( ).count( ) )
	var result = t.parse( "2020-01-01 05:30:00 +0530", "%F %T %z", read )
	std.io.println( "{} {} {}", result.ok( ), result.offset( ).count( ), read = t.clock_cast( cal.YearMonthDay( 2020, 1, 1 ) as t.SysDays, t.UtcClock ) )
	std.io.println( "{} {} {}", t.parse( "2016-12-31 23:59:60", "%F %T", read ).ok( ), read, read = leap )
	result = t.parse( "2016-12-31 18:59:60 -0500", "%F %T %z", read )
	std.io.println( "{} {} {}", result.ok( ), result.offset( ).count( ), read )
	' There was none then, and other clocks have none
	var local as t.LocalSeconds
	std.io.println( "{} {} {} {}", t.parse( "2015-12-31 23:59:60", "%F %T", read ).ok( ), t.parse( "2016-12-31 23:59:60", "%F %T", sys ).ok( ), t.parse_iso8601( "2016-12-31T23:59:60Z", read ).ok( ), t.parse( "2016-12-31 23:59:60", "%F %T", local ).ok( ) )
	std.io.println( "{} {} {} {}", t.parse( "2020-01-01 00:00:00", "%F %T", tai ).ok( ), tai, t.parse_iso8601( "2020-01-01T00:00:00Z", gps ).ok( ), gps )

	var leaps = t.leap_seconds( )
	std.io.println( "{} {} {}", leaps[0].date, leaps[0].value, leaps.size( ) >= 27 )
	std.io.println( "{} {} {}", Casts( sys, Unrelated ), Casts( utc, t.SteadyClock ), Casts( utc, t.TaiClock ) )

	' Clocks that have only an epoch
	var own = t.clock_cast( sys, EpochClock )
	std.io.println( "{} {} {} {} {}", own.time_since_epoch( ) = mil.time_since_epoch( ), t.clock_cast( own, t.SystemClock ) = sys, t.clock_cast( own, t.UtcClock ) = utc and t.clock_cast( utc, EpochClock ) = own, t.clock_cast( own, t.TaiClock ) = t.clock_cast( sys, t.TaiClock ) and t.clock_cast( t.clock_cast( sys, t.GpsClock ), EpochClock ) = own, t.clock_cast( own, MilClock ) = mil and t.clock_cast( mil, EpochClock ) = own )
	std.io.println( "{} {} {} {}", t.SystemClock.epoch, t.UtcClock.epoch, t.TaiClock.epoch, t.GpsClock.epoch )
	std.io.println( "{} {} {} {}", EpochIsZero( t.UtcClock ), EpochIsZero( t.TaiClock ), EpochIsZero( t.GpsClock ), EpochIsZero( EpochClock ) )
	' Days stay days, and smaller units are kept
	std.io.println( "{} {} {}", t.clock_cast( EpochClock.epoch, EpochClock ).time_since_epoch( ), t.clock_cast( EpochClock.epoch + t.Hours( 12 ), EpochClock ).time_since_epoch( ), t.clock_cast( t.BasicTimePoint( of EpochClock, t.Days )( ), t.SystemClock ).time_since_epoch( ) )
	std.io.println( "{} {}", Casts( sys, OddClock ), Casts( t.now( ), EpochClock ) )
	return 0
endfunction
