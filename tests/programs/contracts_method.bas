' EXPECT: exit 0
class Counter
	var n = Int32( 0 )

	function Add( x as Int32 )
		Pre( self.n >= 0 )
		Post( n >= x )
		n = n + x
	endfunction
endclass

function MayThrow( n as Int32 ) as Int32
	Post( Result > 0 )
	if n = 0 then
		throw n
	endif
	return n
endfunction

function Reset( x as Int32 mutable ) as Int32
	Post( x = 1 )
	try
		x = 1
		return x
	finally
		x = 2
	endtry
endfunction

function Main( ) as Int32
	var x = Int32( 0 )
	var r = Reset( x )
	if r <> 1 or x <> 2 then
		return 1
	endif
	var c = Counter( )
	c.Add( 2 )
	try
		return MayThrow( 0 )
	catch( _ as Int32 )
		return MayThrow( c.n ) - 2
	endtry
endfunction
