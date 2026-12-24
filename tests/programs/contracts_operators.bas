' EXPECT: exit 0
' FLAGS: -fno-inline
class BoxedInt
	var value = Int32( 0 )
endclass

class Ring
	var items as BoxedInt[]

	function Ring( n as Int64 )
		items = BoxedInt[n]
	endfunction

	operator []( index as Int64 ) as BoxedInt
		Pre( index >= 0 and index < items.size( ), "ring index {} out of range for size {}", index, items.size( ) )
		return items[index]
	endoperator

	operator []=( index as Int64, item as BoxedInt )
		Pre( index >= 0 and index < items.size( ), "ring index {} out of range for size {}", index, items.size( ) )
		items[index] = item
	endoperator

	operator ()( index as Int64 ) as Int32
		Pre( index >= 0 and index < items.size( ) )
		return items[index].value
	endoperator

	operator as Int64
		Post( Result >= 0 )
		return items.size( )
	endoperator
endclass

operator SAFEDIV( lhs as Int32, rhs as Int32 ) as Int32
	Pre( rhs <> 0, "divide by zero" )
	return lhs / rhs
endoperator

function SumRing( r as Ring ) as Int32
	var total = Int32( 0 )
	for i = 0 to r.items.size( )
		total = total + r[i].value
	next
	return total
endfunction

function Main( ) as Int32
	var r = Ring( 3 )
	for i = 0 to r.items.size( )
		r[i].value = ( i + 1 ) as Int32
	next
	if SumRing( r ) <> 6 or r( 2 ) <> 3 or ( r as Int64 ) <> 3 then
		return 1
	endif
	if ( Int32( 12 ) SAFEDIV Int32( 3 ) ) <> 4 then
		return 2
	endif
	return 0
endfunction
