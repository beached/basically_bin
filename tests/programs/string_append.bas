' EXPECT: exit 0
' OUTPUT: 0
' OUTPUT: 401 402 403
' OUTPUT: 41 42 41
' OUTPUT: 41 é
' Appending to text that is inside a String, and on the heap with and without
' room, against the units that it should have
function Wrong( pieces as String[], count as Int64 ) as Int64
	var text = ""
	var units as Char8[]
	var wrong = 0
	for i = 0 to count
		var piece = pieces[i % pieces.size( )]
		text.append( piece )
		units.append_all( piece.code_units( ) )
		if text.code_units( ).size( ) <> units.size( ) or text <> String( units ) or text.size( ) <> String( units ).size( ) then
			wrong = wrong + 1
		endif
	next
	return wrong
endfunction

function Main( ) as Int32
	var cr = Char( 13 as CodePoint )
	var lf = Char( 10 as CodePoint )
	var wrong = 0
	for n = 1 to 70
		var piece = ""
		for i = 0 to n
			piece.append( "abcdefghij"[i % 10] )
		next
		wrong = wrong + Wrong( { piece }, 80 )
		wrong = wrong + Wrong( { piece, "", "x", piece + cr, lf as String + piece, "é" }, 40 )
	next
	std.io.println( wrong )

	' "\r\n" is one Char, whichever way its two parts come together
	var line = ""
	for i = 0 to 400
		line.append( "x"[0] )
	next
	line.append( cr )
	std.io.print( "{}", line.size( ) )
	var other = line
	line.append( lf )
	line.append( "x" )
	std.io.print( " {}", line.size( ) )
	other.append( lf as String + "ab" )
	std.io.println( " {}", other.size( ) )

	' The same after text of more than 22 units
	var forty = "abcdefghijabcdefghijabcdefghijabcdefghij"
	var a = forty + cr
	std.io.print( "{}", a.size( ) )
	a.append( lf as String + "x" )
	std.io.print( " {}", a.size( ) )
	var b = forty
	b.append( cr )
	b.append( lf )
	std.io.println( " {}", b.size( ) )

	' Text that stops being ASCII
	b = forty
	b.append( "é"[0] )
	std.io.println( "{} {}", b.size( ), b[40] )
	return 0
endfunction
