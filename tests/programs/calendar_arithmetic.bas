' EXPECT: exit 0
' OUTPUT: 1461335 days
' OUTPUT: 2023-02-31 is not a valid date, 2023-03-03, 2023-03-31
' std.calendar: adding months and years, and counting days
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

function Date( )
	for y1 = 2010 to 2016
		for m1 = 1 to 13
			var date = cal.Year( y1 ) / m1 / 9
			Check( "Date 24 months", date + std.time.Months( 24 ) = cal.Year( y1 + 2 ) / m1 / 9 )
			Check( "Date -24 months", date - std.time.Months( 24 ) = cal.Year( y1 - 2 ) / m1 / 9 )
			for n = -24 to 25
				var m = std.time.Months( n )
				var moved = date + m
				Check( "Date months", cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) = m )
				Check( "Date months back", moved - m = date and moved + -m = date and -m + moved = date )
			next
			for n = -2 to 6
				var y = std.time.Years( n )
				var moved = date + y
				Check( "Date years", ( cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) ).floor( std.time.Years ) = y )
				Check( "Date years back", moved - y = date and moved + -y = date and -y + moved = date )
			next
		next
	next
endfunction

function Last( )
	for y1 = 2010 to 2016
		for m1 = 1 to 13
			var date = cal.last / m1 / ( y1 )
			Check( "Last 24 months", date + std.time.Months( 24 ) = cal.last / m1 / ( y1 + 2 ) )
			Check( "Last -24 months", date - std.time.Months( 24 ) = cal.last / m1 / ( y1 - 2 ) )
			for n = -24 to 25
				var m = std.time.Months( n )
				var moved = date + m
				Check( "Last months", cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) = m )
				Check( "Last months back", moved - m = date and moved + -m = date and -m + moved = date )
			next
			for n = -2 to 6
				var y = std.time.Years( n )
				var moved = date + y
				Check( "Last years", ( cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) ).floor( std.time.Years ) = y )
				Check( "Last years back", moved - y = date and moved + -y = date and -y + moved = date )
			next
		next
	next
endfunction

function Indexed( )
	for y1 = 2010 to 2016
		for m1 = 1 to 13
			var date = cal.Monday[2] / m1 / ( y1 )
			Check( "Indexed 24 months", date + std.time.Months( 24 ) = cal.Monday[2] / m1 / ( y1 + 2 ) )
			Check( "Indexed -24 months", date - std.time.Months( 24 ) = cal.Monday[2] / m1 / ( y1 - 2 ) )
			for n = -24 to 25
				var m = std.time.Months( n )
				var moved = date + m
				Check( "Indexed months", cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) = m )
				Check( "Indexed months back", moved - m = date and moved + -m = date and -m + moved = date )
			next
			for n = -2 to 6
				var y = std.time.Years( n )
				var moved = date + y
				Check( "Indexed years", ( cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) ).floor( std.time.Years ) = y )
				Check( "Indexed years back", moved - y = date and moved + -y = date and -y + moved = date )
			next
		next
	next
endfunction

function LastWeekday( )
	for y1 = 2010 to 2016
		for m1 = 1 to 13
			var date = cal.Monday[cal.last] / m1 / ( y1 )
			Check( "LastWeekday 24 months", date + std.time.Months( 24 ) = cal.Monday[cal.last] / m1 / ( y1 + 2 ) )
			Check( "LastWeekday -24 months", date - std.time.Months( 24 ) = cal.Monday[cal.last] / m1 / ( y1 - 2 ) )
			for n = -24 to 25
				var m = std.time.Months( n )
				var moved = date + m
				Check( "LastWeekday months", cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) = m )
				Check( "LastWeekday months back", moved - m = date and moved + -m = date and -m + moved = date )
			next
			for n = -2 to 6
				var y = std.time.Years( n )
				var moved = date + y
				Check( "LastWeekday years", ( cal.YearMonth( moved.year( ), moved.month( ) ) - cal.YearMonth( date.year( ), date.month( ) ) ).floor( std.time.Years ) = y )
				Check( "LastWeekday years back", moved - y = date and moved + -y = date and -y + moved = date )
			next
		next
	next
endfunction

' Every day from -1000-01-01 to 3000-12-31 is one after the day before
function EveryDay( ) as Int64
	var before = cal.YearMonthDay( -1000, 1, 1 ) as std.time.SysDays - std.time.Days( 1 )
	var weekday_before = cal.Weekday( before )
	var count = 0
	var wrong = 0
	for year = -1000 to 3001
		for month = 1 to 13
			var length = ( cal.Year( year ) / month / cal.last ).day( ).number( )
			for day = 1 to length + 1
				var date = cal.YearMonthDay( year, month, day )
				var days = date as std.time.SysDays
				var weekday = cal.Weekday( days )
				if not date.ok( ) or days <> before + std.time.Days( 1 ) or cal.YearMonthDay( days ) <> date or not weekday.ok( ) or weekday <> weekday_before + std.time.Days( 1 ) or cal.YearMonthWeekday( days ) as std.time.SysDays <> days then
					wrong = wrong + 1
				endif
				before = days
				weekday_before = weekday
				count = count + 1
			next
		next
	next
	Check( "every day", wrong = 0 )
	return count
endfunction

function Weekdays( )
	' Each row is a day less Sunday to Saturday
	var a = { { 0, 6, 5, 4, 3, 2, 1 }, { 1, 0, 6, 5, 4, 3, 2 }, { 2, 1, 0, 6, 5, 4, 3 }, { 3, 2, 1, 0, 6, 5, 4 }, { 4, 3, 2, 1, 0, 6, 5 }, { 5, 4, 3, 2, 1, 0, 6 }, { 6, 5, 4, 3, 2, 1, 0 } }
	for x = 0 to 7
		for y = 0 to 7
			var between = std.time.Days( a[x][y] )
			Check( "weekday difference", cal.Weekday( x ) - cal.Weekday( y ) = between )
			Check( "weekday minus", cal.Weekday( x ) - between = cal.Weekday( y ) )
			Check( "weekday plus", cal.Weekday( x ) = cal.Weekday( y ) + between and cal.Weekday( x ) = between + cal.Weekday( y ) )
		next
		for y = -21 to 21
			var rest = y % 7
			if rest < 0 then
				rest = rest + 7
			endif
			var moved = cal.Weekday( x ) + std.time.Days( y )
			Check( "weekday around", moved.ok( ) and moved - cal.Weekday( x ) = std.time.Days( rest ) )
			Check( "weekday around back", cal.Weekday( x ) - std.time.Days( y ) = cal.Weekday( x ) + std.time.Days( -y ) )
		next
	next
endfunction

' Any unit that is a whole number of months or years counts them
function Decades( )
	alias Decades = std.time.BasicDuration( of Int32, std.Ratio( of 315569520, 1 ) )
	alias Decamonths = std.time.BasicDuration( of Int32, std.Ratio( of 26297460, 1 ) )
	var decade = Decades( 1 )
	var decamonth = Decamonths( 1 )
	Check( "month and decade", cal.Year( 2001 ) / 2 + decade = cal.Year( 2011 ) / 2 and decade + cal.Year( 2001 ) / 2 = cal.Year( 2011 ) / 2 )
	Check( "month less decade", cal.Year( 2001 ) / 2 - decade = cal.Year( 1991 ) / 2 )
	Check( "date and decamonth", cal.YearMonthDay( 2001, 2, 10 ) + decamonth = cal.YearMonthDay( 2001, 12, 10 ) )
	Check( "date less decamonth", cal.YearMonthDay( 2001, 2, 10 ) - decamonth = cal.YearMonthDay( 2000, 4, 10 ) )
	Check( "last and decade", cal.Year( 2001 ) / 2 / cal.last + decade = cal.Year( 2011 ) / 2 / cal.last )
endfunction

function Main( ) as Int32
	Date( )
	Last( )
	Indexed( )
	LastWeekday( )
	Weekdays( )
	Decades( )
	std.io.println( "{} days", EveryDay( ) )
	' A date that does not exist is only a problem when days are counted
	var date = cal.YearMonthDay( 2023, 1, 31 ) + std.time.Months( 1 )
	std.io.println( "{}, {}, {}", date, date as std.time.SysDays, date + std.time.Months( 1 ) )
	return 0
endfunction
