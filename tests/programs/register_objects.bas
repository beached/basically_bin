' EXPECT: exit 0
' OUTPUT: 10 20 13 60 15 40 200 100
' OUTPUT: done
' Small, trivially copyable classes (up to 2 registers) are passed by value
' in registers when read-only (and for non-mutating self), avoiding pointer
' indirection and aliasing copies.  Larger classes, MUTABLE parameters,
' mutating methods, and classes with destructors stay by pointer.

class Wrap
	var value as Int64
	function Get( ) as Int64
		return value
	endfunction
	function Set( v as Int64 )
		value = v
	endfunction
endclass

class Point
	var x as Int64
	var y as Int64
	function Sum( ) as Int64
		return x + y
	endfunction
	function AddTo( target as Point mutable )
		target.x = target.x + x
		target.y = target.y + y
	endfunction
endclass

class Color
	var r as UInt8
	var g as UInt8
	var b as UInt8
	var a as UInt8
endclass

class Big
	var a as Int64
	var b as Int64
	var c as Int64
endclass

class Guard
	var id as Int64
	function ~Guard( )
		std.io.println( "done" )
	endfunction
endclass

noinline function ReadWrap( w as Wrap ) as Int64
	return w.Get( )
endfunction

noinline function AddInto( src as Point, dst as Point mutable )
	dst.x = dst.x + src.x
	dst.y = dst.y + src.y
endfunction

noinline function SumColor( c as Color ) as Int64
	return ( c.r as Int64 ) + ( c.g as Int64 ) + ( c.b as Int64 ) + ( c.a as Int64 )
endfunction

noinline function SumBig( b as Big ) as Int64
	return b.a + b.b + b.c
endfunction

noinline function ReadGuard( g as Guard ) as Int64
	return g.id
endfunction

function Main( ) as Int32
	var w = Wrap( )
	w.value = 10
	var r1 = ReadWrap( w )
	w.Set( 20 )
	var r2 = w.Get( )

	var p = Point( )
	p.x = 5
	p.y = 8
	var s1 = p.Sum( )
	AddInto( p, p )
	' p is now (10, 16)
	p.AddTo( p )
	' p is now (20, 32)
	var s2 = p.Sum( )

	var c = Color( )
	c.r = 1 as UInt8
	c.g = 2 as UInt8
	c.b = 3 as UInt8
	c.a = 9 as UInt8
	var cs = SumColor( c )

	var b = Big( )
	b.a = 10
	b.b = 12
	b.c = 18
	var bs = SumBig( b )

	var g = Guard( )
	g.id = 100
	var gs = ReadGuard( g )

	std.io.println( "{} {} {} {} {} {} {} {}", r1, r2, s1, s2 + 8, cs, bs, gs * 2, gs )
	return 0
endfunction
