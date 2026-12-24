' EXPECT: exit 0
' OUTPUT: + 2
' OUTPUT: , 1
' OUTPUT: other
' OUTPUT: low high high
' OUTPUT: plus!

enum Kind
	plus
	minus
	comma = 1000
	last = 2000000
endenum

' Every value has a case, so nothing is needed after endswitch
function Text( kind as Kind ) as String
	switch kind
		case Kind.plus
			return "+"
		case Kind.minus
			return "-"
		case Kind.comma
			return ","
		case Kind.last
			return "last"
	endswitch
endfunction

function Binding( kind as Kind ) as Int32
	switch kind
		case Kind.plus, Kind.minus
			return 2
		case Kind.comma to Kind.last
			return 1
	endswitch
endfunction

function Describe( kind as Kind ) as String
	switch kind
		case Kind.plus
			return "plus"
		default
			return "other"
	endswitch
endfunction

' A case that is not a constant does not count, so this needs a default
function Matches( kind as Kind, wanted as Kind ) as String
	switch kind
		case wanted
			return "high"
		default
			return "low"
	endswitch
endfunction

' The case is chosen when compiling
function Fixed( kind as Kind const ) as String
	switch kind
		case Kind.plus
			return "plus!"
		case Kind.minus, Kind.comma, Kind.last
			return "not plus"
	endswitch
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", Text( Kind.plus ), Binding( Kind.minus ) )
	std.io.println( "{} {}", Text( Kind.comma ), Binding( Kind.last ) )
	std.io.println( "{}", Describe( Kind.last ) )
	std.io.println( "{} {} {}", Matches( Kind.plus, Kind.last ), Matches( Kind.last, Kind.last ), Matches( Kind.comma, Kind.comma ) )
	std.io.println( "{}", Fixed( Kind.plus ) )
	return 0
endfunction
