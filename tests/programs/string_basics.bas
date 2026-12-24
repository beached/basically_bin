' EXPECT: exit 0
' Strings are values.  A literal's units are borrowed until they are changed
class Person
	var name = "nobody"
	var nick as String
endclass

function Greeting( name as String ) as String
	return "Hello, " + name + "!"
endfunction

function Shout( text as String mutable )
	text.append( "!" )
endfunction

' Changes its own copy
function Longer( text as String ) as Int64
	text.append( text )
	return text.size( )
endfunction

function Main( ) as Int32
	var empty as String
	if empty.size( ) <> 0 or empty <> "" then
		return 1
	endif
	var a = "abc"
	var b = a
	b.append( "def" )
	if a <> "abc" or b <> "abcdef" or a.size( ) <> 3 or b.size( ) <> 6 then
		return 2
	endif
	b[1] = Char( "X" )
	if b <> "aXcdef" or b[1] <> Char( "X" ) then
		return 3
	endif
	if Greeting( "World" ) <> "Hello, World!" then
		return 4
	endif
	Shout( a )
	if a <> "abc!" or Longer( a ) <> 8 or a.size( ) <> 4 then
		return 5
	endif
	a.append( a )
	if a <> "abc!abc!" then
		return 6
	endif
	' The literal is unchanged each time it is evaluated
	for n = 0 to 3
		var s = "abc"
		s[0] = Char( "z" )
		if s <> "zbc" then
			return 7
		endif
	next
	' Ordering
	if not ( "abc" < "abd" ) or "abc" > "abcd" or ( "b" <=> "a" ) <> 1 or "a" >= "b" or not ( "a" <= "a" ) then
		return 8
	endif
	' In classes and arrays
	var p as Person
	p.nick = p.name + "2"
	var names = { "x", p.name, p.nick }
	names.append( "y" )
	var all = ""
	foreach name in names
		name.append( ";" )
		all.append( name )
	next
	if all <> "x;nobody;nobody2;y;" or names[0] <> "x;" or p.name <> "nobody" then
		return 9
	endif
	return 0
endfunction
