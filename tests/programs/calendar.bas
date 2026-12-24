' EXPECT: exit 0
' OUTPUT: 2015 01 Jan Sat
' OUTPUT: 2015/Aug Feb/28 Sun[1] Sun[last]
' OUTPUT: 2015-08-09 2015/Aug/last 2015/Aug/Fri[2] 2015/Aug/Fri[last]
' OUTPUT: 13 is not a valid month, 32 is not a valid day, 8 is not a valid weekday, 2015-02-29 is not a valid date
' OUTPUT: -0005-01-02 May/last May/Mon[last]
' std.calendar: making, comparing and printing dates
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

function Values( )
	Check( "cal.Month( 0 ).ok( ) = false", cal.Month( 0 ).ok( ) = false )
	Check( "cal.Month( 13 ).ok( ) = false", cal.Month( 13 ).ok( ) = false )
	Check( "cal.Day( 0 ).ok( ) = false", cal.Day( 0 ).ok( ) = false )
	Check( "cal.Day( 32 ).ok( ) = false", cal.Day( 32 ).ok( ) = false )
	Check( "cal.Weekday( 8 ).ok( ) = false", cal.Weekday( 8 ).ok( ) = false )
	Check( "cal.Weekday( 7 ) = cal.Sunday", cal.Weekday( 7 ) = cal.Sunday )
	Check( "cal.Year( -32767 ).ok( )", cal.Year( -32767 ).ok( ) )
	Check( "cal.Year( 32767 ).ok( )", cal.Year( 32767 ).ok( ) )
	Check( "cal.Year( 32768 ).ok( ) = false", cal.Year( 32768 ).ok( ) = false )
	Check( "cal.Month( 1 ).ok( )", cal.Month( 1 ).ok( ) )
	Check( "cal.Month( 6 ).ok( )", cal.Month( 6 ).ok( ) )
	Check( "cal.Month( 12 ).ok( )", cal.Month( 12 ).ok( ) )
	Check( "cal.Day( 1 ).ok( )", cal.Day( 1 ).ok( ) )
	Check( "cal.Day( 29 ).ok( )", cal.Day( 29 ).ok( ) )
	Check( "cal.Day( 31 ).ok( )", cal.Day( 31 ).ok( ) )
	Check( "cal.Weekday( 0 ).ok( )", cal.Weekday( 0 ).ok( ) )
	Check( "cal.Weekday( 1 ).ok( )", cal.Weekday( 1 ).ok( ) )
	Check( "cal.Weekday( 2 ).ok( )", cal.Weekday( 2 ).ok( ) )
	Check( "cal.Weekday( 3 ).ok( )", cal.Weekday( 3 ).ok( ) )
	Check( "cal.Weekday( 4 ).ok( )", cal.Weekday( 4 ).ok( ) )
	Check( "cal.Weekday( 5 ).ok( )", cal.Weekday( 5 ).ok( ) )
	Check( "cal.Weekday( 6 ).ok( )", cal.Weekday( 6 ).ok( ) )
	Check( "cal.Weekday( 7 ).ok( )", cal.Weekday( 7 ).ok( ) )
	Check( "cal.January = cal.Month( 1 )", cal.January = cal.Month( 1 ) )
	Check( "cal.February = cal.Month( 2 )", cal.February = cal.Month( 2 ) )
	Check( "cal.March = cal.Month( 3 )", cal.March = cal.Month( 3 ) )
	Check( "cal.April = cal.Month( 4 )", cal.April = cal.Month( 4 ) )
	Check( "cal.May = cal.Month( 5 )", cal.May = cal.Month( 5 ) )
	Check( "cal.June = cal.Month( 6 )", cal.June = cal.Month( 6 ) )
	Check( "cal.July = cal.Month( 7 )", cal.July = cal.Month( 7 ) )
	Check( "cal.August = cal.Month( 8 )", cal.August = cal.Month( 8 ) )
	Check( "cal.September = cal.Month( 9 )", cal.September = cal.Month( 9 ) )
	Check( "cal.October = cal.Month( 10 )", cal.October = cal.Month( 10 ) )
	Check( "cal.November = cal.Month( 11 )", cal.November = cal.Month( 11 ) )
	Check( "cal.December = cal.Month( 12 )", cal.December = cal.Month( 12 ) )
	Check( "cal.Sunday = cal.Weekday( 0 )", cal.Sunday = cal.Weekday( 0 ) )
	Check( "cal.Monday = cal.Weekday( 1 )", cal.Monday = cal.Weekday( 1 ) )
	Check( "cal.Tuesday = cal.Weekday( 2 )", cal.Tuesday = cal.Weekday( 2 ) )
	Check( "cal.Wednesday = cal.Weekday( 3 )", cal.Wednesday = cal.Weekday( 3 ) )
	Check( "cal.Thursday = cal.Weekday( 4 )", cal.Thursday = cal.Weekday( 4 ) )
	Check( "cal.Friday = cal.Weekday( 5 )", cal.Friday = cal.Weekday( 5 ) )
	Check( "cal.Saturday = cal.Weekday( 6 )", cal.Saturday = cal.Weekday( 6 ) )
	Check( "cal.January < cal.February", cal.January < cal.February )
	Check( "cal.February >= cal.January", cal.February >= cal.January )
	Check( "not cal.January > cal.February", not cal.January > cal.February )
	Check( "cal.Sunday <> cal.Monday", cal.Sunday <> cal.Monday )
	Check( "cal.March + std.time.Months( 7 ) = cal.October", cal.March + std.time.Months( 7 ) = cal.October )
	Check( "cal.March + std.time.Months( 27 ) = cal.June", cal.March + std.time.Months( 27 ) = cal.June )
	Check( "std.time.Months( 27 ) + cal.March = cal.June", std.time.Months( 27 ) + cal.March = cal.June )
	Check( "cal.March - std.time.Months( 7 ) = cal.August", cal.March - std.time.Months( 7 ) = cal.August )
	Check( "cal.March - std.time.Months( 27 ) = cal.December", cal.March - std.time.Months( 27 ) = cal.December )
	Check( "cal.March - cal.February = std.time.Months( 1 )", cal.March - cal.February = std.time.Months( 1 ) )
	Check( "cal.February - cal.March = std.time.Months( 11 )", cal.February - cal.March = std.time.Months( 11 ) )
	Check( "cal.Year( 2015 ) - cal.Year( 2010 ) = std.time.Years( 5 )", cal.Year( 2015 ) - cal.Year( 2010 ) = std.time.Years( 5 ) )
	Check( "cal.Year( 2015 ) - std.time.Years( 5 ) = cal.Year( 2010 )", cal.Year( 2015 ) - std.time.Years( 5 ) = cal.Year( 2010 ) )
	Check( "std.time.Years( 5 ) + cal.Year( 2010 ) = cal.Year( 2015 )", std.time.Years( 5 ) + cal.Year( 2010 ) = cal.Year( 2015 ) )
	Check( "cal.Day( 3 ) + std.time.Days( 7 ) = cal.Day( 10 )", cal.Day( 3 ) + std.time.Days( 7 ) = cal.Day( 10 ) )
endfunction

function Dates( )
	Check( "std.time.Days( 7 ) + cal.Day( 3 ) = cal.Day( 10 )", std.time.Days( 7 ) + cal.Day( 3 ) = cal.Day( 10 ) )
	Check( "cal.Day( 3 ) + std.time.Weeks( 1 ) = cal.Day( 10 )", cal.Day( 3 ) + std.time.Weeks( 1 ) = cal.Day( 10 ) )
	Check( "std.time.Weeks( 1 ) + cal.Day( 3 ) = cal.Day( 10 )", std.time.Weeks( 1 ) + cal.Day( 3 ) = cal.Day( 10 ) )
	Check( "cal.Day( 7 ) - std.time.Days( 3 ) = cal.Day( 4 )", cal.Day( 7 ) - std.time.Days( 3 ) = cal.Day( 4 ) )
	Check( "cal.Day( 3 ) - cal.Day( 7 ) = std.time.Days( -4 )", cal.Day( 3 ) - cal.Day( 7 ) = std.time.Days( -4 ) )
	Check( "cal.Day( 25 ) - cal.Day( 11 ) = std.time.Weeks( 2 )", cal.Day( 25 ) - cal.Day( 11 ) = std.time.Weeks( 2 ) )
	Check( "( ( cal.Year( 2015 ) / 8 / 9 ) as std.time.SysDays ).time_since_epoch( ) = std.time.Days( 16656 )", ( ( cal.Year( 2015 ) / 8 / 9 ) as std.time.SysDays ).time_since_epoch( ) = std.time.Days( 16656 ) )
	Check( "( cal.YearMonthDay( 1969, 12, 31 ) as std.time.SysDays ).time_since_epoch( ) = std.time.Days( -1 )", ( cal.YearMonthDay( 1969, 12, 31 ) as std.time.SysDays ).time_since_epoch( ) = std.time.Days( -1 ) )
	Check( "cal.YearMonthDay( std.time.SysDays( std.time.Days( 16656 ) ) ) = cal.YearMonthDay( 2015, 8, 9 )", cal.YearMonthDay( std.time.SysDays( std.time.Days( 16656 ) ) ) = cal.YearMonthDay( 2015, 8, 9 ) )
	Check( "cal.YearMonthDay( std.time.SysDays( std.time.Days( -1 ) ) ) = cal.YearMonthDay( 1969, 12, 31 )", cal.YearMonthDay( std.time.SysDays( std.time.Days( -1 ) ) ) = cal.YearMonthDay( 1969, 12, 31 ) )
	Check( "cal.YearMonthDay( 2015, 8, 9 ) > cal.YearMonthDay( 1969, 12, 31 )", cal.YearMonthDay( 2015, 8, 9 ) > cal.YearMonthDay( 1969, 12, 31 ) )
	Check( "( cal.Year( 2000 ) / cal.February / 29 ).ok( )", ( cal.Year( 2000 ) / cal.February / 29 ).ok( ) )
	Check( "( cal.Year( 2000 ) / cal.February / 30 ).ok( ) = false", ( cal.Year( 2000 ) / cal.February / 30 ).ok( ) = false )
	Check( "( cal.Year( 2100 ) / cal.February / 28 ).ok( )", ( cal.Year( 2100 ) / cal.February / 28 ).ok( ) )
	Check( "( cal.Year( 2100 ) / cal.February / 29 ).ok( ) = false", ( cal.Year( 2100 ) / cal.February / 29 ).ok( ) = false )
	Check( "cal.YearMonthDay( 2100, 2, 28 ) as std.time.SysDays + std.time.Days( 1 ) = cal.YearMonthDay( 2100, 3, 1 ) as std.time.SysDays", cal.YearMonthDay( 2100, 2, 28 ) as std.time.SysDays + std.time.Days( 1 ) = cal.YearMonthDay( 2100, 3, 1 ) as std.time.SysDays )
	Check( "cal.YearMonthDay( 2000, 3, 1 ) as std.time.SysDays - cal.YearMonthDay( 2000, 2, 28 ) as std.time.SysDays = std.time.Days( 2 )", cal.YearMonthDay( 2000, 3, 1 ) as std.time.SysDays - cal.YearMonthDay( 2000, 2, 28 ) as std.time.SysDays = std.time.Days( 2 ) )
	Check( "cal.January / 31 / 2015 = cal.YearMonthDay( cal.January / cal.last / 2015 )", cal.January / 31 / 2015 = cal.YearMonthDay( cal.January / cal.last / 2015 ) )
	Check( "cal.February / 28 / 2015 = cal.YearMonthDay( cal.February / cal.last / 2015 )", cal.February / 28 / 2015 = cal.YearMonthDay( cal.February / cal.last / 2015 ) )
	Check( "cal.March / 31 / 2015 = cal.YearMonthDay( cal.March / cal.last / 2015 )", cal.March / 31 / 2015 = cal.YearMonthDay( cal.March / cal.last / 2015 ) )
	Check( "cal.April / 30 / 2015 = cal.YearMonthDay( cal.April / cal.last / 2015 )", cal.April / 30 / 2015 = cal.YearMonthDay( cal.April / cal.last / 2015 ) )
	Check( "cal.May / 31 / 2015 = cal.YearMonthDay( cal.May / cal.last / 2015 )", cal.May / 31 / 2015 = cal.YearMonthDay( cal.May / cal.last / 2015 ) )
	Check( "cal.June / 30 / 2015 = cal.YearMonthDay( cal.June / cal.last / 2015 )", cal.June / 30 / 2015 = cal.YearMonthDay( cal.June / cal.last / 2015 ) )
	Check( "cal.July / 31 / 2015 = cal.YearMonthDay( cal.July / cal.last / 2015 )", cal.July / 31 / 2015 = cal.YearMonthDay( cal.July / cal.last / 2015 ) )
	Check( "cal.August / 31 / 2015 = cal.YearMonthDay( cal.August / cal.last / 2015 )", cal.August / 31 / 2015 = cal.YearMonthDay( cal.August / cal.last / 2015 ) )
	Check( "cal.September / 30 / 2015 = cal.YearMonthDay( cal.September / cal.last / 2015 )", cal.September / 30 / 2015 = cal.YearMonthDay( cal.September / cal.last / 2015 ) )
	Check( "cal.October / 31 / 2015 = cal.YearMonthDay( cal.October / cal.last / 2015 )", cal.October / 31 / 2015 = cal.YearMonthDay( cal.October / cal.last / 2015 ) )
	Check( "cal.November / 30 / 2015 = cal.YearMonthDay( cal.November / cal.last / 2015 )", cal.November / 30 / 2015 = cal.YearMonthDay( cal.November / cal.last / 2015 ) )
	Check( "cal.December / 31 / 2015 = cal.YearMonthDay( cal.December / cal.last / 2015 )", cal.December / 31 / 2015 = cal.YearMonthDay( cal.December / cal.last / 2015 ) )
	Check( "cal.January / 31 / 2016 = cal.YearMonthDay( cal.January / cal.last / 2016 )", cal.January / 31 / 2016 = cal.YearMonthDay( cal.January / cal.last / 2016 ) )
	Check( "cal.February / 29 / 2016 = cal.YearMonthDay( cal.February / cal.last / 2016 )", cal.February / 29 / 2016 = cal.YearMonthDay( cal.February / cal.last / 2016 ) )
	Check( "cal.March / 31 / 2016 = cal.YearMonthDay( cal.March / cal.last / 2016 )", cal.March / 31 / 2016 = cal.YearMonthDay( cal.March / cal.last / 2016 ) )
	Check( "cal.April / 30 / 2016 = cal.YearMonthDay( cal.April / cal.last / 2016 )", cal.April / 30 / 2016 = cal.YearMonthDay( cal.April / cal.last / 2016 ) )
	Check( "cal.May / 31 / 2016 = cal.YearMonthDay( cal.May / cal.last / 2016 )", cal.May / 31 / 2016 = cal.YearMonthDay( cal.May / cal.last / 2016 ) )
	Check( "cal.June / 30 / 2016 = cal.YearMonthDay( cal.June / cal.last / 2016 )", cal.June / 30 / 2016 = cal.YearMonthDay( cal.June / cal.last / 2016 ) )
	Check( "cal.July / 31 / 2016 = cal.YearMonthDay( cal.July / cal.last / 2016 )", cal.July / 31 / 2016 = cal.YearMonthDay( cal.July / cal.last / 2016 ) )
	Check( "cal.August / 31 / 2016 = cal.YearMonthDay( cal.August / cal.last / 2016 )", cal.August / 31 / 2016 = cal.YearMonthDay( cal.August / cal.last / 2016 ) )
	Check( "cal.September / 30 / 2016 = cal.YearMonthDay( cal.September / cal.last / 2016 )", cal.September / 30 / 2016 = cal.YearMonthDay( cal.September / cal.last / 2016 ) )
	Check( "cal.October / 31 / 2016 = cal.YearMonthDay( cal.October / cal.last / 2016 )", cal.October / 31 / 2016 = cal.YearMonthDay( cal.October / cal.last / 2016 ) )
	Check( "cal.November / 30 / 2016 = cal.YearMonthDay( cal.November / cal.last / 2016 )", cal.November / 30 / 2016 = cal.YearMonthDay( cal.November / cal.last / 2016 ) )
	Check( "cal.December / 31 / 2016 = cal.YearMonthDay( cal.December / cal.last / 2016 )", cal.December / 31 / 2016 = cal.YearMonthDay( cal.December / cal.last / 2016 ) )
	Check( "( cal.February / 29 ).ok( )", ( cal.February / 29 ).ok( ) )
	Check( "( cal.February / 30 ).ok( ) = false", ( cal.February / 30 ).ok( ) = false )
	Check( "cal.MonthDay( cal.Month( 0 ), cal.Day( 1 ) ).ok( ) = false", cal.MonthDay( cal.Month( 0 ), cal.Day( 1 ) ).ok( ) = false )
	Check( "cal.February / 28 < cal.March / 1", cal.February / 28 < cal.March / 1 )
	Check( "cal.YearMonthDay( ( cal.Friday[2] / 8 / 2015 ) as std.time.SysDays ) = cal.YearMonthDay( 2015, 8, 14 )", cal.YearMonthDay( ( cal.Friday[2] / 8 / 2015 ) as std.time.SysDays ) = cal.YearMonthDay( 2015, 8, 14 ) )
	Check( "cal.YearMonthDay( ( cal.Friday[cal.last] / 8 / 2015 ) as std.time.SysDays ) = cal.YearMonthDay( 2015, 8, 28 )", cal.YearMonthDay( ( cal.Friday[cal.last] / 8 / 2015 ) as std.time.SysDays ) = cal.YearMonthDay( 2015, 8, 28 ) )
	Check( "cal.YearMonthWeekday( std.time.SysDays( std.time.Days( 16661 ) ) ) = cal.Friday[2] / 8 / 2015", cal.YearMonthWeekday( std.time.SysDays( std.time.Days( 16661 ) ) ) = cal.Friday[2] / 8 / 2015 )
	Check( "( cal.Friday[5] / 8 / 2015 ).ok( ) = false", ( cal.Friday[5] / 8 / 2015 ).ok( ) = false )
	Check( "( cal.Monday[5] / 8 / 2015 ).ok( )", ( cal.Monday[5] / 8 / 2015 ).ok( ) )
	Check( "cal.Friday[2] / 8 / 2015 <> cal.Saturday[1] / 8 / 2015", cal.Friday[2] / 8 / 2015 <> cal.Saturday[1] / 8 / 2015 )
	Check( "cal.Year( 2024 ) / cal.February / 29 = cal.February / 29 / 2024", cal.Year( 2024 ) / cal.February / 29 = cal.February / 29 / 2024 )
	Check( "cal.Day( 29 ) / cal.February / 2024 = cal.Year( 2024 ) / ( cal.February / 29 )", cal.Day( 29 ) / cal.February / 2024 = cal.Year( 2024 ) / ( cal.February / 29 ) )
	Check( "cal.last / 2 / 2024 = cal.Year( 2024 ) / 2 / cal.last", cal.last / 2 / 2024 = cal.Year( 2024 ) / 2 / cal.last )
	Check( "cal.Year( 2024 ) / ( cal.February / cal.last ) = cal.February / cal.last / cal.Year( 2024 )", cal.Year( 2024 ) / ( cal.February / cal.last ) = cal.February / cal.last / cal.Year( 2024 ) )
	Check( "cal.Year( 2024 ) / 5 / cal.Monday[cal.last] = cal.May / cal.Monday[cal.last] / 2024", cal.Year( 2024 ) / 5 / cal.Monday[cal.last] = cal.May / cal.Monday[cal.last] / 2024 )
	Check( "cal.Monday[3] / cal.January / 2024 = cal.Year( 2024 ) / ( cal.January / cal.Monday[3] )", cal.Monday[3] / cal.January / 2024 = cal.Year( 2024 ) / ( cal.January / cal.Monday[3] ) )
endfunction

' These have no meaning, so they do not compile
function Meaningless( )
	Check( "no cal.Day( 1 ) + cal.Day( 1 )", not std.refl.valid( cal.Day( 1 ) + cal.Day( 1 ) ) )
	Check( "no std.time.Days( 1 ) - cal.Day( 1 )", not std.refl.valid( std.time.Days( 1 ) - cal.Day( 1 ) ) )
	Check( "no std.time.Days( 1 ) - cal.Sunday", not std.refl.valid( std.time.Days( 1 ) - cal.Sunday ) )
	Check( "no cal.May / cal.Monday[1] < cal.May / cal.Monday[2]", not std.refl.valid( cal.May / cal.Monday[1] < cal.May / cal.Monday[2] ) )
	Check( "no cal.January + cal.January", not std.refl.valid( cal.January + cal.January ) )
	Check( "no std.time.Months( 1 ) - cal.January", not std.refl.valid( std.time.Months( 1 ) - cal.January ) )
	Check( "no std.time.Months( 1 ) - cal.Year( 1 ) / 1", not std.refl.valid( std.time.Months( 1 ) - cal.Year( 1 ) / 1 ) )
	Check( "no std.time.Months( 1 ) - cal.YearMonthDay( 1, 1, 1 )", not std.refl.valid( std.time.Months( 1 ) - cal.YearMonthDay( 1, 1, 1 ) ) )
	Check( "no cal.Day( 1 ) / cal.Day( 1 )", not std.refl.valid( cal.Day( 1 ) / cal.Day( 1 ) ) )
	Check( "no 1 / cal.January", not std.refl.valid( 1 / cal.January ) )
	Check( "no 1 / cal.Year( 1 )", not std.refl.valid( 1 / cal.Year( 1 ) ) )
	Check( "no cal.last / cal.last", not std.refl.valid( cal.last / cal.last ) )
	Check( "no cal.May / 1 / cal.May / 1", not std.refl.valid( cal.May / 1 / cal.May / 1 ) )
	Check( "no cal.January / cal.January", not std.refl.valid( cal.January / cal.January ) )
	Check( "no cal.January / cal.Year( 1 )", not std.refl.valid( cal.January / cal.Year( 1 ) ) )
	Check( "no cal.Sunday[1] / cal.Sunday[1]", not std.refl.valid( cal.Sunday[1] / cal.Sunday[1] ) )
	Check( "no cal.Year( 1 ) / cal.Year( 1 )", not std.refl.valid( cal.Year( 1 ) / cal.Year( 1 ) ) )
	Check( "no cal.Sunday < cal.Monday", not std.refl.valid( cal.Sunday < cal.Monday ) )
	Check( "no cal.Sunday + cal.Sunday", not std.refl.valid( cal.Sunday + cal.Sunday ) )
	Check( "no cal.YearMonthDay( 1, 1, 1 ) - cal.YearMonthDay( 1, 1, 1 )", not std.refl.valid( cal.YearMonthDay( 1, 1, 1 ) - cal.YearMonthDay( 1, 1, 1 ) ) )
	Check( "no cal.YearMonthDay( 1, 1, 1 ) + cal.YearMonthDay( 1, 1, 1 )", not std.refl.valid( cal.YearMonthDay( 1, 1, 1 ) + cal.YearMonthDay( 1, 1, 1 ) ) )
	Check( "no cal.Year( 1 ) / 1 + cal.Year( 1 ) / 1", not std.refl.valid( cal.Year( 1 ) / 1 + cal.Year( 1 ) / 1 ) )
	Check( "no cal.Year( 1 ) + cal.Year( 1 )", not std.refl.valid( cal.Year( 1 ) + cal.Year( 1 ) ) )
	Check( "no std.time.Years( 1 ) - cal.Year( 1 )", not std.refl.valid( std.time.Years( 1 ) - cal.Year( 1 ) ) )
	Check( "no std.time.Years( 1 ) - cal.YearMonthDay( 1, 1, 1 )", not std.refl.valid( std.time.Years( 1 ) - cal.YearMonthDay( 1, 1, 1 ) ) )
	Check( "no cal.YearMonthDay( 1, 1, 1 ) + std.time.Days( 1 )", not std.refl.valid( cal.YearMonthDay( 1, 1, 1 ) + std.time.Days( 1 ) ) )
endfunction

function Main( ) as Int32
	Values( )
	Dates( )
	Meaningless( )
	std.io.println( "{} {} {} {}", cal.Year( 2015 ), cal.Day( 1 ), cal.January, cal.Saturday )
	std.io.println( "{} {} {} {}", cal.Year( 2015 ) / 8, cal.February / 28, cal.Sunday[1], cal.Sunday[cal.last] )
	std.io.println( "{} {} {} {}", cal.YearMonthDay( 2015, 8, 9 ), cal.Year( 2015 ) / 8 / cal.last, cal.Friday[2] / 8 / 2015, cal.Friday[cal.last] / 8 / 2015 )
	std.io.println( "{}, {}, {}, {}", cal.Month( 13 ), cal.Day( 32 ), cal.Weekday( 8 ), cal.YearMonthDay( 2015, 2, 29 ) )
	std.io.println( "{} {} {}", cal.YearMonthDay( -5, 1, 2 ), cal.May / cal.last, cal.May / cal.Monday[cal.last] )
	return 0
endfunction
