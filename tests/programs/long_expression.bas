' EXPECT: exit 0
' OUTPUT: xxxxxxxxxxxxxxx---------------
' A long chain of + on Strings, whose operators are calls.  Choosing each
' call's overload checks its operands again, so without remembering what an
' operand checked as, this took time exponential in the chain's length
function Main( ) as Int32
	var s = "x"
	std.io.println( "{}{}{}{}{}{}{}{}{}{}{}{}{}{}{}---------------", s, s, s, s, s, s, s, s, s, s, s, s, s, s, s )
	return 0
endfunction
