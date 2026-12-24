' EXPECT: exit 0
' OUTPUT: [     29 Feb 2024] [29/02/24**] 13h
' OUTPUT: 2024-02-29T13:14:15Z, Thu Feb 29 13:14:15 2024
' OUTPUT: <%x> { Money { cents = 5 } }
' Patterns in formats: {:%F}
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

alias MicroFortnights = std.time.BasicDuration( of Int64, std.Ratio( of 756, 625 ) )

' A class of a program can have patterns too
class Money
	var cents = 5

	function format( pattern as String ) as String
		return "<" + pattern + ">"
	endfunction
endclass

function Check( text as String, expected as String )
	if text <> expected then
		std.io.println( "failed: {} is not {}", text, expected )
	endif
endfunction

function Shown( )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 20001, 6, 1 ) as std.time.SysDays ), "200 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 20000, 6, 1 ) as std.time.SysDays ), "200 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 19999, 6, 1 ) as std.time.SysDays ), "199 99" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 2001, 6, 1 ) as std.time.SysDays ), "20 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 2000, 6, 1 ) as std.time.SysDays ), "20 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 1999, 6, 1 ) as std.time.SysDays ), "19 99" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 101, 6, 1 ) as std.time.SysDays ), "01 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 100, 6, 1 ) as std.time.SysDays ), "01 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 99, 6, 1 ) as std.time.SysDays ), "00 99" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 1, 6, 1 ) as std.time.SysDays ), "00 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( 0, 6, 1 ) as std.time.SysDays ), "00 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -1, 6, 1 ) as std.time.SysDays ), "-01 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -99, 6, 1 ) as std.time.SysDays ), "-01 99" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -100, 6, 1 ) as std.time.SysDays ), "-01 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -101, 6, 1 ) as std.time.SysDays ), "-02 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -1999, 6, 1 ) as std.time.SysDays ), "-20 99" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -2000, 6, 1 ) as std.time.SysDays ), "-20 00" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -2001, 6, 1 ) as std.time.SysDays ), "-21 01" )
	Check( std.format( "{:%C %y}", cal.YearMonthDay( -19999, 6, 1 ) as std.time.SysDays ), "-200 99" )
	Check( std.format( "{:%F %T}", cal.YearMonthDay( -32767, 1, 1 ) as std.time.SysDays ), "-32767-01-01 00:00:00" )
	Check( std.format( "{:%Y-%m-%d %H:%M:%S}", cal.YearMonthDay( 32767, 12, 31 ) as std.time.SysDays ), "32767-12-31 00:00:00" )
	Check( std.format( "{:%F %T}", cal.YearMonthDay( 32767, 12, 31 ) as std.time.SysDays + std.time.Microseconds( 86399999999 ) ), "32767-12-31 23:59:59.999999" )
	Check( std.format( "{:%Y-%m-%d %H:%M:%S}", cal.YearMonthDay( 32767, 12, 31 ) as std.time.SysDays + std.time.Microseconds( 86399999999 ) ), "32767-12-31 23:59:59.999999" )
	Check( std.format( "{:%F %T}", cal.YearMonthDay( -32767, 1, 1 ) as std.time.SysDays + MicroFortnights( 1 ) ), "-32767-01-01 00:00:01.2096" )
	Check( std.format( "{:%F %T}", cal.YearMonthDay( 32767, 12, 31 ) as std.time.SysDays + MicroFortnights( 1 ) ), "32767-12-31 00:00:01.2096" )
	Check( std.format( "{:%F}", cal.YearMonthDay( -32767, 1, 1 ) ), "-32767-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( -1, 1, 1 ) ), "-0001-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( -999, 1, 1 ) ), "-0999-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( -1000, 1, 1 ) ), "-1000-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( 1, 1, 1 ) ), "0001-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( 999, 1, 1 ) ), "0999-01-01" )
	Check( std.format( "{:%F}", cal.YearMonthDay( 1000, 1, 1 ) ), "1000-01-01" )
	Check( std.format( "{:%T}", std.time.Seconds( -3723 ) ), "-01:02:03" )
	Check( std.format( "{:%R}", std.time.Seconds( -3723 ) ), "-01:02" )
	Check( std.format( "{:%H:%M:%S}", std.time.Seconds( -3723 ) ), "-01:02:03" )
	Check( std.format( "{:%Q}", std.time.Seconds( -3723 ) ), "-3723" )
	Check( std.format( "{:%H %T}", std.time.Seconds( -3723 ) ), "-01 01:02:03" )
	Check( std.format( "{:%T %H}", std.time.Seconds( -3723 ) ), "-01:02:03 01" )
	Check( std.format( "{:%R %S}", std.time.Seconds( -3723 ) ), "-01:02 03" )
	Check( std.format( "{:%Q %T}", std.time.Seconds( -3723 ) ), "-3723 01:02:03" )
	Check( std.format( "{:%T %Q}", std.time.Seconds( -3723 ) ), "-01:02:03 3723" )
	Check( std.format( "{:%X}", std.time.Seconds( -3723 ) ), "-01:02:03" )
	Check( std.format( "{:%r}", std.time.Seconds( -3723 ) ), "-01:02:03 AM" )
	Check( std.format( "{:%T}", std.time.Milliseconds( -50 ) ), "-00:00:00.050" )
	Check( std.format( "{:%R:%S}", std.time.Milliseconds( -50 ) ), "-00:00:00.050" )
	Check( std.format( "{:%T %R}", std.time.Seconds( 3723 ) ), "01:02:03 01:02" )
	Check( std.format( "{:%b %B %h}", cal.March ), "Mar March Mar" )
	Check( std.format( "{:%Y}", cal.Year( 2017 ) ), "2017" )
	Check( std.format( "{:%m}", cal.March ), "03" )
	Check( std.format( "{:%d}", cal.Day( 25 ) ), "25" )
	Check( std.format( "{:%Y-%m}", cal.Year( 2017 ) / 3 ), "2017-03" )
	Check( std.format( "{:%m/%d}", cal.March / 25 ), "03/25" )
	Check( std.format( "{:%w}", cal.Wednesday ), "3" )
	Check( std.format( "{:%F %A}", cal.Friday[cal.last] / 8 / 2015 ), "2015-08-28 Friday" )
	Check( std.format( "{:%F}", cal.YearMonthDay( 2023, 2, 31 ) ), "2023-02-31" )
	Check( std.format( "{:%j %H%% %Q%q}", std.time.Hours( 75 ) ), "3 75% 75h" )
	Check( std.format( "{:%I:%M %p}", std.time.HhMmSs( of std.time.Minutes )( std.time.Minutes( 815 ) ) ), "01:35 PM" )
	Check( std.format( "{:%T}", std.time.BasicDuration( of Float64, std.One )( 1.5 ) ), "00:00:01.500000000" )
endfunction

function Main( ) as Int32
	Shown( )
	var date = cal.YearMonthDay( 2024, 2, 29 )
	var time = date as std.time.SysDays + std.time.Seconds( 47655 )
	std.io.println( "[{:>16%d %b %Y}] [{0:*<10%d/%m/%y}] {:%Hh}", date, time )
	std.io.println( "{:%FT%TZ}, {0:%c}", time )
	std.io.println( "{:%x} {{ {} }}", Money( ), Money( ) )
	return 0
endfunction
