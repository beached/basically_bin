' EXPECT: exit 1
' Main's arguments hold the program's name, and no others when there are none
function Main( args as String[] ) as Int32
	return args.size( ) as Int32
endfunction
