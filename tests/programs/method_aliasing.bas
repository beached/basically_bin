' EXPECT: exit 0
' An object passed to its own member function that changes it is a copy
class Pair
	var a = Int64( 1 )
	var b = Int64( 0 )

	function take( other as Pair )
		a = 5
		b = other.a
	endfunction

	function TakeMe( )
		a = 1
		take( self )
	endfunction
endclass

function Main( ) as Int32
	var p as Pair
	p.take( p )
	if p.a <> 5 or p.b <> 1 then
		return 1
	endif
	var q as Pair
	q.a = 3
	q.TakeMe( )
	if q.a <> 5 or q.b <> 1 then
		return 2
	endif
	return 0
endfunction
