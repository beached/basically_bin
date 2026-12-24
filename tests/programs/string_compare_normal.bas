' EXPECT: exit 0
' OUTPUT: true true false
' OUTPUT: false true
' OUTPUT: true false
' OUTPUT: true true
' OUTPUT: b é true 日本 日語
' Whether a String is normalized is remembered, and forgotten when it changes
function combined( ) as String
	return "e" + Char( 769 as UInt32 as CodePoint )
endfunction

function Main( ) as Int32
	var short = "é"
	var long = combined( )
	std.io.println( "{} {} {}", short = long, long = short, short < long or long < short )
	' Known by now, and then changed by adding to them
	short.append( "x" )
	std.io.println( "{} {}", short = long, short > long )
	long.append( "x" )
	std.io.println( "{} {}", short = long, short <> long )
	' An accent joins the letter that was the last one
	var letter = "ée"
	var other = "éé"
	var before = letter = other
	letter.append( Char( 769 as UInt32 as CodePoint ) as String )
	var after = letter = other
	letter[0] = "a"[0]
	other[0] = "a"[0]
	std.io.println( "{} {}", not before and after, letter = other )
	var words = { "日語", "é日", "é", combined( ) + "日", "b", "日本" }
	words.sort( )
	std.io.println( "{} {} {} {} {}", words[0], words[1], words[2] = words[3] and words[2] = "é日", words[4], words[5] )
	return 0
endfunction
