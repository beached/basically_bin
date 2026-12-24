' EXPECT: error stands for itself
class Map
	alias Key = Value[]
	alias Value = Key
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
