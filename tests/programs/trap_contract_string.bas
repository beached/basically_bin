' EXPECT: trap
' MESSAGE: char 3 out of range for size 3
function CharAt( s as String, index as Int64 ) as Char
	Pre( index >= 0 and index < s.size( ), "char {} out of range for size {}", index, s.size( ) )
	return s[index]
endfunction

function Main( args as String[] ) as Int32
	var s = "éaé"
	var c = CharAt( s, args.size( ) + 2 )
	return c.code_units( ).size( ) as Int32
endfunction
