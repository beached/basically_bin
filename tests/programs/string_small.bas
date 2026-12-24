' EXPECT: exit 0
' OUTPUT: 21 true 22 true 23 true 24 true
' OUTPUT: 20 21 22 25
' OUTPUT: abcdefghijklmnopqrstuv abcdefghijklmnopqrstuvw
' OUTPUT: 22 23
' OUTPUT: -9223372036854775808 18446744073709551615
' OUTPUT: 8 22 abcdefghijklmnopqrst日
' OUTPUT: 21 24
' OUTPUT: a literal of more than 22 units a literal of more than 22 units!
' OUTPUT: 46 46
' OUTPUT: 0 true
declare function strlen lib "c" ( text as CString ) as UInt64

const inside = "ab" + "cd"
const outside = "a literal of more " + "than 22 units"

unsafe function Lengths( _ as String[] )
	' C needs the 0 after the text, wherever it is
	for n = 21 to 25
		var text = ""
		while text.size( ) < n
			text.append( "x" )
		wend
		if n > 21 then
			std.io.print( " " )
		endif
		std.io.print( "{} {}", n, strlen( text ) = n as UInt64 )
	next
	std.io.println( )
endfunction

function Main( args as String[] ) as Int32
	Lengths( args )

	' Copies on both sides of the limit are apart from what they copy
	var a = "abcdefghijklmnopqrst"
	var b = a
	b.append( "u" )
	var c = b
	c.append( "v" )
	var d = c
	d.append( "wxy" )
	std.io.println( "{} {} {} {}", a.size( ), b.size( ), c.size( ), d.size( ) )
	d = c
	d.append( "w" )
	std.io.println( "{} {}", c, d )
	std.io.println( "{} {}", c.code_units( ).size( ), d.code_units( ).size( ) )
	std.io.println( "{} {}", ( -9223372036854775807 - 1 ) as String, ( 9223372036854775807 as UInt64 * 2 + 1 ) as String )

	' Replacing a Char with a longer one moves it to the heap
	var e = "日本日本日本日z"
	std.io.println( "{} {} {}", e.size( ), e.code_units( ).size( ), a + "日"[0] )
	c = a + "u"
	c[0] = "日"[0]
	c[1] = "é"[0]
	std.io.println( "{} {}", c.size( ), c.code_units( ).size( ) )

	' A change of a borrowed literal does not change others
	var f = outside
	f.append( "!" )
	std.io.println( "{} {}", outside, f )

	' Appending to itself
	c = "abcdefghijklmnopqrstuvw"
	c.append( c )
	d = "abcdefghijklmnopqrstuvw"
	d = d + d
	std.io.println( "{} {}", c.size( ), d.size( ) )
	c = ""
	std.io.println( "{} {}", c.size( ), inside = "abcd" )
	return 0
endfunction
