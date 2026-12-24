' EXPECT: exit 0
' OUTPUT: 13:00:00 13:07:05.022 13:07:06.0480
' OUTPUT: 00:00:03 00:00:03.000 00:00:00.003 00:00:03.6288
' OUTPUT: 00:00:01 00:00:00.5 00:00:00.333333 00:00:00.25 00:00:00.125
' OUTPUT: 00:00:00.0001 00:00:00.000000000000000001
' OUTPUT: -25:01:01.001 00:00:01.500000000 true
' OUTPUT: 2024-02-29 12:00:00 | 2024-02-29 12:34:56.789 | 1969-12-31 23:59:59
' OUTPUT: 2024-02-29 true
' OUTPUT: false 2024-02-29
' OUTPUT: true
' std.time.HhMmSs, and times as text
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

' Prints what is false
function Check( what as String, holds as Boolean )
	if not holds then
		std.io.println( "failed: {}", what )
	endif
endfunction

alias MicroFortnights = std.time.BasicDuration( of Int64, std.Ratio( of 756, 625 ) )

function Of( of D )( time as D ) as std.time.HhMmSs( of D )
	return std.time.HhMmSs( of D )( time )
endfunction

function Part( of Num as Int64 const, Den as Int64 const )( _ as std.Ratio( of Num, Den ) ) as String
	return std.time.HhMmSs( of std.time.BasicDuration( of Int64, std.Ratio( of Num, Den ) ) )( std.time.BasicDuration( of Int64, std.Ratio( of Num, Den ) )( 1 ) ) as String
endfunction

function Main( ) as Int32
	var ms = Of( std.time.Hours( 13 ) + std.time.Minutes( 7 ) + std.time.Seconds( 5 ) + std.time.Milliseconds( 22 ) )
	var fine = std.time.Hours( 13 ) + std.time.Minutes( 7 ) + MicroFortnights( 5 )
	var mf = Of( fine )
	Check( "ms.hours( ) = std.time.Hours( 13 )", ms.hours( ) = std.time.Hours( 13 ) )
	Check( "ms.minutes( ) = std.time.Minutes( 7 )", ms.minutes( ) = std.time.Minutes( 7 ) )
	Check( "ms.seconds( ) = std.time.Seconds( 5 )", ms.seconds( ) = std.time.Seconds( 5 ) )
	Check( "ms.subseconds( ) = std.time.Milliseconds( 22 )", ms.subseconds( ) = std.time.Milliseconds( 22 ) )
	Check( "ms.to_duration( ) = std.time.Hours( 13 ) + std.time.Minutes( 7 ) + std.time.Seconds( 5 ) + std.time.Milliseconds( 22 )", ms.to_duration( ) = std.time.Hours( 13 ) + std.time.Minutes( 7 ) + std.time.Seconds( 5 ) + std.time.Milliseconds( 22 ) )
	Check( "mf.hours( ) = std.time.Hours( 13 )", mf.hours( ) = std.time.Hours( 13 ) )
	Check( "mf.minutes( ) = std.time.Minutes( 7 )", mf.minutes( ) = std.time.Minutes( 7 ) )
	Check( "mf.seconds( ) = std.time.Seconds( 6 )", mf.seconds( ) = std.time.Seconds( 6 ) )
	Check( "mf.subseconds( ).count( ) = 480", mf.subseconds( ).count( ) = 480 )
	Check( "mf.to_duration( ) = fine", mf.to_duration( ) = fine )
	std.io.println( "{} {} {}", Of( std.time.Hours( 13 ) ), ms, mf )
	std.io.println( "{} {} {} {}", Of( std.time.Seconds( 3 ) ), Of( std.time.Milliseconds( 3000 ) ), Of( std.time.Milliseconds( 3 ) ), Of( MicroFortnights( 3 ) ) )
	' As many decimals as show the unit, or 6
	std.io.println( "{} {} {} {} {}", Part( std.Ratio( of 1, 1 )( ) ), Part( std.Ratio( of 1, 2 )( ) ), Part( std.Ratio( of 1, 3 )( ) ), Part( std.Ratio( of 1, 4 )( ) ), Part( std.Ratio( of 1, 8 )( ) ) )
	std.io.println( "{} {}", Part( std.Ratio( of 1, 10000 )( ) ), Part( std.Ratio( of 1, 1000000000000000000 )( ) ) )
	std.io.println( "{} {} {}", Of( std.time.Milliseconds( -90061001 ) ), Of( std.time.BasicDuration( of Float64, std.One )( 1.5 ) ), Of( std.time.Minutes( -1 ) ).is_negative( ) )
	' Times as a date and a time of day
	var noon = cal.YearMonthDay( 2024, 2, 29 ) as std.time.SysDays + std.time.Hours( 12 )
	std.io.println( "{} | {} | {}", noon, noon + std.time.Minutes( 34 ) + std.time.Milliseconds( 56789 ), std.time.SysSeconds( std.time.Seconds( -1 ) ) )
	std.io.println( "{} {}", ( noon + std.time.Seconds( 1 ) ).floor( std.time.Days ), cal.YearMonthDay( noon.floor( std.time.Days ) ) = cal.YearMonthDay( 2024, 2, 29 ) )
	std.io.println( "{} {}", std.refl.valid( noon - std.time.now( ) ), cal.YearMonthDay( 2024, 2, 29 ) as std.time.LocalDays )
	std.io.println( "{}", std.time.now( std.time.SystemClock ) > noon )
	return 0
endfunction
