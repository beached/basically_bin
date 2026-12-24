' EXPECT: exit 0
' OUTPUT: 0
' OUTPUT: true true true false
' OUTPUT: true 1 true
' OUTPUT: true -1 false
' OUTPUT: 3 8 55
' Comparing texts in the object, on the heap and one of each, against comparing
' their units one at a time
const less = "abc" < "abd"
const longer = "a text of more than 22 units" > "a text of more"
const same = "ab" + "c" = "abc"
const other = "abc" = "abcd"

function Order( a as Char8[], b as Char8[] ) as Int32
	for i = 0 to a.size( )
		if i >= b.size( ) then
			return 1 as Int32
		elseif a[i] <> b[i] then
			return a[i] <=> b[i]
		endif
	next
	return a.size( ) <=> b.size( )
endfunction

function Wrong( a as String, b as String ) as Int64
	var order = Order( a.code_units( ), b.code_units( ) )
	if ( a <=> b ) <> order or ( a = b ) <> ( order = 0 ) or ( a <> b ) <> ( order <> 0 ) or ( a < b ) <> ( order < 0 ) then
		return 1
	endif
	return 0
endfunction

function Main( ) as Int32
	' Every place that two texts can first differ in, with sizes on both sides of
	' 8, 16 and 22 units
	var zero = Char( 0 as CodePoint )
	var wrong = 0
	var text = ""
	for size = 0 to 41
		wrong = wrong + Wrong( text, text ) + Wrong( text, text + "a" ) + Wrong( text + zero, text ) + Wrong( text + "é", text + "z" )
		for i = 0 to size
			var changed = text
			changed[i] = "~"[0]
			wrong = wrong + Wrong( text, changed ) + Wrong( changed, text ) + Wrong( changed, text + "a" )
			changed[i] = "é"[0]
			wrong = wrong + Wrong( text, changed ) + Wrong( changed, text )
			' Shorter again
			changed[i] = text[i]
			wrong = wrong + Wrong( text, changed ) + Wrong( changed, text )
		next
		text.append( "abcdefghij"[size % 10] )
	next
	std.io.println( wrong )
	std.io.println( "{} {} {} {}", less, longer, same, other )

	' What a longer Char left does not count
	var a = "日b"
	a[0] = "a"[0]
	std.io.println( "{} {} {}", a = "ab", "ab" + "é" <=> a, a < "ac" )
	' The same text in two forms, and an order of the units as unsigned numbers
	var accent = "e" + Char( 769 as CodePoint ) as String
	std.io.println( "{} {} {}", accent = "é", "z" <=> accent, accent < "z" )

	' read lends the units, and does not copy them
	var count = 0
	var total = 0
	foreach s in { "abc", "日本é", "0123456789012345678901234567890123456789012345678901234" } as String[]
		s.read( function( units ) total = units.size( ) )
		if count > 0 then
			std.io.print( " " )
		endif
		std.io.print( "{}", total )
		count = count + 1
	next
	std.io.println( )
	return 0
endfunction
