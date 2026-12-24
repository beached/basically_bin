' EXPECT: exit 0
' The first of Main's arguments is the program's name
function Main( args as String[] ) as Int32
	var first = args[0]
	if first.size( ) = 0 or first <> args[0] then
		return 1
	endif
	return 0
endfunction
