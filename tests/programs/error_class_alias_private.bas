' EXPECT: error ALIAS Key is PRIVATE to CLASS Map
class Map
	private alias Key = Int64
	var k as Key
endclass

function Main( args as String[] ) as Int32
	var k as Map.Key
	return 0
endfunction
