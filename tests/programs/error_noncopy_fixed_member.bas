' EXPECT: error cannot be copied, as its member slots cannot be copied
class Slot
	private var h as Handle
endclass

class Pair
	var slots as Slot[const 2]
endclass

function Main( args as String[] ) as Int32
	var a as Pair
	var b = a
	var c = a
	return 0
endfunction
