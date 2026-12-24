' EXPECT: trap
' An OPERATOR [] that indexes an array past its end is a precondition
' violation
class Points
	var items = Int64[2]

	operator []( index as Int64 ) as Int64
		return items[index]
	endoperator
endclass

function Main( ) as Int32
	var ps as Points
	return ps[2] as Int32
endfunction
