' EXPECT: error cannot be copied
class MoveOnly
	private var h as Handle
	var id = 0

	unsafe function MoveOnly( id as Int64 )
		self.id = id
	endfunction
endclass

function Bad( m as MoveOnly mutable )
	Post( old( m ).id = m.id )
endfunction

unsafe function Main( args as String[] ) as Int32
	var m = MoveOnly( 1 )
	Bad( m )
	return 0
endfunction
