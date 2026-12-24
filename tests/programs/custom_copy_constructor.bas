' EXPECT: exit 0
' OUTPUT: 10 11 11 11 11 10 100 10 11 20 21 10 11
' A class holding a Handle can define an UNSAFE copy constructor.  Verify it
' runs on explicit copy construction, variable copy, assignment, member copy,
' array copy, and aliased call arguments, and does not run on a non-aliased
' read-only call.

class Tracked
	private var raw as Handle
	var tag as Int64

	unsafe function Tracked( )
		tag = 0
	endfunction

	unsafe function Tracked( value as Int64 )
		tag = value
	endfunction

	unsafe function Tracked( other as Tracked )
		raw = other.raw
		tag = other.tag + 1
	endfunction
endclass

class Holder
	var item as Tracked
endclass

noinline function ReadTag( t as Tracked ) as Int64
	return t.tag
endfunction

noinline function ReadHolder( h as Holder ) as Int64
	return h.item.tag
endfunction

noinline function BumpAndRead( src as Tracked, dst as Tracked mutable ) as Int64
	dst.tag = dst.tag + 90
	return src.tag
endfunction

function MakeCopy( t as Tracked ) as Tracked
	return t
endfunction

unsafe function Main( ) as Int32
	var a = Tracked( 10 )
	' Non-aliased read-only call: no copy
	var r0 = ReadTag( a )

	' Explicit copy construction
	var b = Tracked( a )
	' Variable copy (a is used again)
	var c = a
	' Assignment copy
	var d = Tracked( 0 )
	d = a
	' Returned copy
	var e = MakeCopy( a )

	' Aliased call: src must be copied via copy constructor before dst is mutated
	var aliased_src = BumpAndRead( a, a )
	' a.tag is now 100, aliased_src saw a copy of 10 -> 11

	' Member copy inside another small class (h1 used again so h2 copies)
	var h1 = Holder( )
	h1.item = Tracked( 20 )
	var h2 = h1
	var hr1 = ReadHolder( h1 )
	var hr2 = ReadHolder( h2 )

	' Array copy invokes element copy constructor (list used again so list2 copies)
	var list = { Tracked( 10 ) }
	var list2 = list
	var ar1 = list[0].tag
	var ar2 = list2[0].tag

	std.io.println( "{} {} {} {} {} {} {} {} {} {} {} {} {}",
	                r0, b.tag, c.tag, d.tag, e.tag,
	                ReadTag( Tracked( 10 ) ), a.tag,
	                aliased_src - 1, aliased_src, hr1, hr2, ar1, ar2 )
	return 0
endfunction
