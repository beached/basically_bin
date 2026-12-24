' EXPECT: exit 0
' OUTPUT: 6 0 3
' OUTPUT: x=1 y=two z=3.5 w=true
' OUTPUT: [] 0
' OUTPUT: 3: a b c
' OUTPUT: 10
' OUTPUT: 1a a1 | 6
' OUTPUT: 1 Hello 1.1
' OUTPUT: 1 Hello 1.5 200
' OUTPUT: 4: -7 chain 2.25 255
' OUTPUT: 1 2.5 end
' OUTPUT: start
' OUTPUT: 1
' OUTPUT: a 2 3.5
' OUTPUT: b
' OUTPUT: fwd true x
' OUTPUT: 7
' Packs: the rest of a call's arguments.  A function with one is made for
' each call's arguments, as a generic function is, and FOREACH over the pack
' runs its body for each argument, with that argument's type
function Sum( ...values as Int64 ) as Int64
	var total = 0
	foreach value in values
		total = total + value
	next
	return total
endfunction

function Describe( ...args ) as String
	var text = ""
	foreach value in args
		if text.size( ) > 0 then
			text = text + " "
		endif
		text = text + value as String
	next
	return text
endfunction

function Labelled( names as String[], ...args ) as String
	var text = ""
	var n = 0
	foreach value in args
		if n > 0 then
			text = text + " "
		endif
		text = text + names[n] + "=" + value as String
		n = n + 1
	next
	return text
endfunction

function Count( ...args ) as Int64
	return args.size( )
endfunction

function Listed( ...args ) as String
	return args.size( ) as String + ": " + Describe( "a", "b", "c" )
endfunction

' The pack's arguments widen to its type
function Small( ) as Int64
	var a = 1 as Int8
	var b = 2 as Int16
	var c = 3 as Int32
	return Sum( a, b, c, 4 )
endfunction

' A VAR in the body, a nested FOREACH over the same pack, and the pack in a
' loop of its own, where BREAK leaves that loop
function Pairs( ...args ) as String
	var text = ""
	foreach first in args
		var prefix = first as String
		foreach second in args
			if second as String <> prefix then
				text = text + prefix + second as String + " "
			endif
		next
	next
	var total = 0
	for round = 0 to 3
		foreach value in args
			total = total + value as String.size( )
		next
		if round = 2 then
			break
		endif
	next
	return text + "| " + total as String
endfunction

' Passing a pack on: its arguments become the call's
function Show( a as Int32, b as String, c as Float64 ) as String
	return a as String + " " + b + " " + c as String
endfunction

function Pass( ...args ) as String
	return Show( ...args )
endfunction

' A pack that is only passed on, or counted, keeps literals as literals, so
' the function that takes them gives them their types
function Narrow( a as Int32, b as String, c as Float32, d as UInt8 ) as String
	return a as String + " " + b + " " + c as String + " " + d as String
endfunction

function PassOn( ...args ) as String
	return Narrow( ...args )
endfunction

function Outer( ...args ) as String
	return args.size( ) as String + ": " + PassOn( ...args )
endfunction

' BREAK and CONTINUE directly in a FOREACH over a pack
function UntilStop( ...args ) as String
	var text = ""
	foreach value in args
		if value as String = "stop" then
			break
		endif
		if value as String = "skip" then
			continue
		endif
		text = text + value as String + " "
	next
	return text + "end"
endfunction

' Packs in a constructor and member functions
class Log
	var lines as String[]

	function Log( ...parts )
		foreach part in parts
			lines.append( part as String )
		next
	endfunction

	function Add( prefix as String, ...parts )
		var line = prefix
		foreach part in parts
			line = line + " " + part as String
		next
		lines.append( line )
	endfunction

	function Count( ...parts ) as Int64
		return lines.size( ) + parts.size( )
	endfunction

	function Forward( ...parts )
		Add( "fwd", ...parts )
	endfunction
endclass

function Main( ) as Int32
	std.io.println( "{} {} {}", Sum( 1, 2, 3 ), Sum( ), Count( 1, "x", 2.5 ) )
	std.io.println( Labelled( { "x", "y", "z", "w" }, 1, "two", 3.5, true ) )
	std.io.println( "[{}] {}", Describe( ), Count( ) )
	std.io.println( Listed( 1, 2, 3 ) )
	std.io.println( Small( ) as String )
	std.io.println( "{}", Pairs( "1", "a" ) )
	std.io.println( Pass( 1 as Int32, "Hello", 1.1 ) )
	std.io.println( PassOn( 1, "Hello", 1.5, 200 ) )
	std.io.println( Outer( -7, "chain", 2.25, 255 ) )
	std.io.println( UntilStop( 1, "skip", 2.5, "stop", 3 ) )
	var log = Log( "start", 1 )
	log.Add( "a", 2, 3.5 )
	log.Add( "b" )
	log.Forward( true, "x" )
	foreach line in log.lines
		std.io.println( line )
	next
	std.io.println( log.Count( 1, 2 ) as String )
	return 0
endfunction
