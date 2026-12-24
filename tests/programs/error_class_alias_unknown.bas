' EXPECT: error Unknown type Map.Value
class Map
	alias Key = Int64
endclass

function Main( args as String[] ) as Int32
	var k as Map.Value
	return 0
endfunction
