' EXPECT: exit 0
' OUTPUT: 34 -300 [word] [] true
' std.time.parse: reading dates and times with patterns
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

alias cal = std.calendar

alias SysMilliseconds = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Milliseconds )
alias SysMinutes = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Minutes )
alias SysHours = std.time.BasicTimePoint( of std.time.SystemClock, std.time.Hours )

' Prints what is not read as expected, from a String and from Char8s after
' others.  Without a value, nothing is changed
function Read( text as String, pattern as String const, before, expected, ok as Boolean, count as Int64 )
	var value = before
	var again = before
	var result = std.time.parse( text, pattern, value )
	if result.ok( ) <> ok or value <> expected or ( count >= 0 and ok and result.count( ) <> count ) then
		std.io.println( "failed: \"{}\" with {}: {} {} {}", text, pattern, result.ok( ), result.count( ), value )
	endif
	var units = ( "é1" + text ).code_units( )
	var second = std.time.parse( units, pattern, again, 3 )
	if second.ok( ) <> ok or again <> expected or std.time.parse( "é1" + text, pattern, again, 2 ).count( ) <> result.count( ) then
		std.io.println( "failed: units of \"{}\" with {}", text, pattern )
	endif
endfunction

function Patterns( )
	Read( "Sun 2016-12-11", "%a %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 14 )
	Read( "Sun 2016-12-11", "%A %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 14 )
	Read( "Sunday 2016-12-11", "%a %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 17 )
	Read( "Sunday 2016-12-11", "%A %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 17 )
	Read( "Sun  2016-12-11", "%a %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 15 )
	Read( "Sun 2016-12-11", "%a  %F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 14 )
	Read( "Dec 11 2016", "%b %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 11 )
	Read( "Dec 11 2016", "%B %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 11 )
	Read( "Dec 11 2016", "%h %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 11 )
	Read( "December 11 2016", "%b %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 16 )
	Read( "December 11 2016", "%B %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 16 )
	Read( "December 11 2016", "%h %d %Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 16 )
	Read( "20 16 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 11 )
	Read( "12/11/16", "%D", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 8 )
	Read( "12/11/16", "%x", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 8 )
	Read( "Dec 2016-12-11", "%a %F", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "Sat 2016-12-11", "%a %F", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "Dece 11 2016", "%b %d %Y", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "Sun Dec 11 14:02:43 2016", "%c", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 50563000 ), true, 24 )
	Read( "Sun Dec 11 14:02:43 -2016", "%c", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-11 14:02:43", "%F %X", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 50563000 ), true, 19 )
	Read( "-2 1 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( -101, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "-1 0 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( -100, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "-1 99 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( -99, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 11 )
	Read( "-1 1 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( -1, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "0 0 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 0, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "0 1 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 1, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "0 99 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 99, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "1 0 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 100, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "1 1 12 11", "%C %y %m %d", std.time.SysDays( ), cal.YearMonthDay( 101, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016 09 12", "%Y %d %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 9 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "2016 09 12", "%Y %e %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 9 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "2016 9 12", "%Y %d %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 9 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016 9 12", "%Y %e %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 9 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016 +9 12", "%Y %d %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 +9 12", "%Y %e %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 -9 12", "%Y %d %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 -9 12", "%Y %e %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 31 11", "%Y %e %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016-12-13", "%F", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 13 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "2016-12-13", "%F", cal.YearMonthDay( ), cal.YearMonthDay( 2016, 12, 13 ), true, 10 )
	Read( "2016-12-11 15", "%F %H", SysHours( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 54000000 ), true, 13 )
	Read( "2016-12-11 24", "%F %H", SysHours( ), SysHours( ), false, -1 )
	Read( "2026-10-03 13 01", "%F %H %I", std.time.SysSeconds( ), cal.YearMonthDay( 2026, 10, 3 ) as std.time.SysDays + std.time.Milliseconds( 46800000 ), true, 16 )
	Read( "2016-12-11 1 pm", "%F %I %p", SysHours( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 46800000 ), true, 15 )
	Read( "2016-12-11 1 am", "%F %I %p", SysHours( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 3600000 ), true, 15 )
	Read( "2016-12-11 13 am", "%F %I %p", SysHours( ), SysHours( ), false, -1 )
	Read( "2016-12-11 +1 pm", "%F %I %p", SysHours( ), SysHours( ), false, -1 )
	Read( "2016 361", "%Y %j", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 8 )
	Read( "2016 366", "%Y %j", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 31 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 8 )
	Read( "2016 000", "%Y %j", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2015 366", "%Y %j", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 400", "%Y %j", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016 12 09", "%Y %d %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 9, 12 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "2016 12 9", "%Y %d %m", std.time.SysDays( ), cal.YearMonthDay( 2016, 9, 12 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016 12 13", "%Y %d %m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016-12-+3", "%Y-%d-%m", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016-12-11 15", "%F %M", SysMinutes( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 900000 ), true, 13 )
	Read( "2016-12-11 65", "%F %M", SysMinutes( ), SysMinutes( ), false, -1 )
	Read( "2016-12-11 15", "%F %S", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 15000 ), true, 13 )
	Read( "2016-12-11 15.001", "%F %S", SysMilliseconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 15001 ), true, 17 )
	Read( "2016-12-11 60", "%F %S", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-11 15:43:22", "%F %T", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 56602000 ), true, 19 )
	Read( "2016-12-11 15:43:22.001", "%F %T", SysMilliseconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 56602001 ), true, 23 )
	Read( "2016-12-11 15:43:22", "%F %T", SysMilliseconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 56602000 ), true, 19 )
	Read( "15:43:22.001", "%T", std.time.Milliseconds( ), std.time.Milliseconds( 56602001 ), true, 12 )
	Read( "2016-12-11 24:43:22", "%F %T", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-11 15:60:22", "%F %T", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-11 15:43:60", "%F %T", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-11 11pm", "%F %I%p", SysHours( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 82800000 ), true, 15 )
	Read( "1986-12-01 01:01:01 pm", "%Y-%m-%d %I:%M:%S %p", std.time.SysSeconds( ), cal.YearMonthDay( 1986, 12, 1 ) as std.time.SysDays + std.time.Milliseconds( 46861000 ), true, 22 )
	Read( "1986-12-01 01:01:01", "%Y-%m-%d %I:%M:%S", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "Sep 16, 2025 10:29:51 PM -0300", "%b %d, %Y %I:%M:%S %p %z", std.time.SysSeconds( ), cal.YearMonthDay( 2025, 9, 17 ) as std.time.SysDays + std.time.Milliseconds( 5391000 ), true, 30 )
	Read( "Sep 16, 2025 10:29:51 AM -0300", "%b %d, %Y %I:%M:%S %p %z", std.time.SysSeconds( ), cal.YearMonthDay( 2025, 9, 16 ) as std.time.SysDays + std.time.Milliseconds( 48591000 ), true, 30 )
	Read( "2016-12-26 1:36:57 pm", "%F %r", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 49017000 ), true, 21 )
	Read( "2016-12-26 13:36", "%F %R", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 48960000 ), true, 16 )
	Read( "2016-52-1", "%Y-%U-%w", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016-52-1", "%Y-%W-%w", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016-52-1", "%G-%V-%w", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2016-52-1", "%G-%V-%u", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "20 16-52-1", "%C %g-%V-%w", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "20 16-52-1", "%C %g-%V-%u", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 10 )
	Read( "2020-53-7", "%G-%V-%u", std.time.SysDays( ), cal.YearMonthDay( 2021, 1, 3 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 9 )
	Read( "2021-53-1", "%G-%V-%u", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2021-00-1", "%G-%V-%u", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2026", "%Y", cal.Year( ), cal.Year( 2026 ), true, -1 )
	Read( "32767", "%Y", cal.Year( ), cal.Year( 3276 ), true, -1 )
	Read( "32767", "%5Y", cal.Year( ), cal.Year( 32767 ), true, -1 )
	Read( "32768", "%5Y", cal.Year( ), cal.Year( ), false, -1 )
	Read( "32767", "%6Y", cal.Year( ), cal.Year( 32767 ), true, -1 )
	Read( "32767", "%10Y", cal.Year( ), cal.Year( 32767 ), true, -1 )
	Read( "-32767", "%5Y", cal.Year( ), cal.Year( -3276 ), true, -1 )
	Read( "-32767", "%6Y", cal.Year( ), cal.Year( -32767 ), true, -1 )
	Read( "-32768", "%6Y", cal.Year( ), cal.Year( ), false, -1 )
	Read( "2016-12-26 15:53:22 -0500", "%F %T %z", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 75202000 ), true, 25 )
	Read( "2016-12-26 15:53:22 -0500", "%F %T %z", std.time.LocalSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.LocalDays + std.time.Seconds( 57202 ), true, 25 )
	Read( "2016-12-26 15:53:22 -05:00", "%F %T %Ez", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 75202000 ), true, 26 )
	Read( "2016-12-26 15:53:22 -0459", "%F %T %z", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 26 ) as std.time.SysDays + std.time.Milliseconds( 75142000 ), true, 25 )
	Read( "2016-12-26 15:53:22 -+500", "%F %T %z", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 -+500", "%F %T %Ez", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 --500", "%F %T %z", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 --500", "%F %T %Ez", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 -0460", "%F %T %z", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 +0099", "%F %T %z", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 -4:60", "%F %T %Ez", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2016-12-26 15:53:22 +1:99", "%F %T %Ez", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "2017-2-15T13:13:13", "%FT%TZ", std.time.SysSeconds( ), std.time.SysSeconds( ), false, -1 )
	Read( "05/04/17", " %D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 8 )
	Read( " 05/04/17", " %D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 9 )
	Read( "  05/04/17", " %D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 10 )
	Read( "05/04/17", "%n%D", cal.YearMonthDay( ), cal.YearMonthDay( ), false, -1 )
	Read( " 05/04/17", "%n%D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 9 )
	Read( "  05/04/17", "%n%D", cal.YearMonthDay( ), cal.YearMonthDay( ), false, -1 )
	Read( "05/04/17", "%t%D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 8 )
	Read( " 05/04/17", "%t%D", cal.YearMonthDay( ), cal.YearMonthDay( 2017, 5, 4 ), true, 9 )
	Read( "  05/04/17", "%t%D", cal.YearMonthDay( ), cal.YearMonthDay( ), false, -1 )
	Read( "3", "%m", cal.Month( ), cal.March, true, 1 )
	Read( "25", "%d", cal.Day( ), cal.Day( 25 ), true, 2 )
	Read( "2017-03", "%Y-%m", cal.YearMonth( ), cal.Year( 2017 ) / 3, true, 7 )
	Read( "1703", "%y%m", cal.YearMonth( ), cal.Year( 2017 ) / 3, true, 4 )
	Read( "3/25", "%m/%d", cal.MonthDay( ), cal.March / 25, true, 4 )
	Read( "3", "%w", cal.Weekday( ), cal.Wednesday, true, 1 )
	Read( "2016-12-13 and more", "%F", cal.YearMonthDay( ), cal.YearMonthDay( 2016, 12, 13 ), true, 10 )
	Read( "2016-12-11 15:43:22.75", "%F %T", std.time.SysSeconds( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 56602000 ), true, 19 )
	Read( "3000-01-01", "%F", std.time.TimePoint( ), std.time.TimePoint( ), false, -1 )
	Read( "2016", "%Y", cal.Month( ), cal.Month( ), false, -1 )
	Read( "12", "%j", std.time.Hours( ), std.time.Hours( 288 ), true, 2 )
	Read( "2016-12-11", "%F", std.time.Seconds( ), std.time.Seconds( ), false, -1 )
	Read( "2016-12-11 23:59:59", "%F %T", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 19 )
	Read( "1969-12-31 23:59:59.999999999", "%F %T", std.time.TimePoint( ), std.time.TimePoint( std.time.Duration( -1 ) ), true, 29 )
	Read( "11%dEcEmBeR2016", "%d%%%B%Y", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 15 )
	Read( "2016", "", std.time.SysDays( ), std.time.SysDays( ), false, -1 )
	Read( "2016-12-11 é!", "%F é", std.time.SysDays( ), cal.YearMonthDay( 2016, 12, 11 ) as std.time.SysDays + std.time.Milliseconds( 0 ), true, 12 )
endfunction

' %H says what %I leaves open, so %p is not needed
function HalfDays( )
	for h = 0 to 24
		for i = 1 to 13
			var expected = h % 12 = i % 12
			var value = std.time.Hours( 99 )
			var other = std.time.Hours( 99 )
			var ok = std.time.parse( std.format( "{} {}", h, i ), "%H %I", value ).ok( )
			if ok <> expected or std.time.parse( std.format( "{} {}", i, h ), "%I %H", other ).ok( ) <> expected or value <> other or ( value = std.time.Hours( h ) ) <> expected then
				std.io.println( "failed: {} {}", h, i )
			endif
		next
	next
endfunction

function Main( ) as Int32
	Patterns( )
	HalfDays( )
	var when = std.time.LocalSeconds( )
	var result = std.time.parse( "2016-12-26 15:53:22 word -0500", "%F %T %Z %z", when )
	var none = std.time.parse( "2016", "%F", when )
	std.io.println( "{} {} [{}] [{}] {}", result.count( ) + 4, result.offset( ).count( ), result.zone( ), none.zone( ), when = cal.YearMonthDay( 2016, 12, 26 ) as std.time.LocalDays + std.time.Seconds( 57202 ) )
	return 0
endfunction
