' EXPECT: error CLASS Map: Key is declared twice
class Map
	alias Key = Int64
	var Key = 1
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
