' EXPECT: error CLASS Points has no OPERATOR []= taking 1 index and a value, so its elements cannot be assigned
class Points
	var items = Int64[2]

	operator []( index as Int64 ) as Int64
		return items[index]
	endoperator
endclass

function Main( args as String[] ) as Int32
	var ps as Points
	ps[0] = 1
	return 0
endfunction
