' EXPECT: exit 0
' OUTPUT: sum=9 first=2 last=4
' OUTPUT: popped=2,4 rem=3 size=1
' OUTPUT: after_scope=5
' OUTPUT: str=el rebind=wo
' OUTPUT: sub=30,40
' OUTPUT: after_pop=20,30
' OUTPUT: custom=10,20,30
' OUTPUT: fixed=7,8,9
' OUTPUT: lambda=9
' OUTPUT: copy=1,2,3,4
' OUTPUT: heap=world,long heap string here
' OUTPUT: mut_param=20 size_after=2
' OUTPUT: dtor=1
' OUTPUT: after_dtor=2
' OUTPUT: multi=1,2,3,4,1,5
' OUTPUT: parser=h,e,3 writer=10,20,3

class Guard
	var id = 0
	function Guard( n as Int64 )
		id = n
	endfunction
	function ~Guard( )
		std.io.println( "dtor={}", id )
	endfunction
endclass

class CustomSeq
	private var items as Int64[]

	function CustomSeq( )
		items = { 10, 20, 30, 40 }
	endfunction

	function size( ) as Int64
		return items.size( )
	endfunction

	operator []( index as Int64 ) as Int64
		return items[index]
	endoperator
endclass

class Parser
	var input as View( of String )

	function Parser( v as View( of String ) )
		input = v
	endfunction

	function next_char( ) as Char
		return input.pop_front( )
	endfunction
endclass

class Writer
	var buf as MutableView( of Int64[] )

	function Writer( v as MutableView( of Int64[] ) )
		buf = v
	endfunction

	function set_pair( a as Int64, b as Int64 )
		buf[0] = a
		buf[1] = b
	endfunction
endclass

function SumView( v as View( of Int64[] ) ) as Int64
	var total = 0
	foreach x in v
		total = total + x
	next
	return total
endfunction

function RunWith( of F )( work as F ) as Int64
	return work( )
endfunction

function PopOne( v as View( of Int64[] ) mutable ) as Int64
	return v.pop_front( )
endfunction

function Main( ) as Int32
	var a = { 1, 2, 3, 4 } as Int64[]
	scope
		var v = a.view( 1, 3 )
		std.io.println( "sum={} first={} last={}", SumView( v ), v.front( ), v.back( ) )
		var f = v.pop_front( )
		var b = v.pop_back( )
		std.io.println( "popped={},{} rem={} size={}", f, b, v[0], v.size( ) )
	endscope
	' Lock released after endscope, so a can now be mutated
	a.append( 5 )
	std.io.println( "after_scope={}", a.size( ) )

	' Rebinding a View( of String ) to another String in an enclosing scope
	var s1 = "hello"
	var s2 = "world"
	scope
		var sv = s1.view( 1, 2 )
		var first_part = std.format( "{}{}", sv[0], sv[1] )
		sv = s2.view( 0, 2 )
		std.io.println( "str={} rebind={}{}", first_part, sv[0], sv[1] )
	endscope

	' Sub-view refers directly to original container, independent of v1.pop_front()
	var nums = { 10, 20, 30, 40, 50 } as Int64[]
	scope
		var v1 = nums.view( 1, 4 )
		var v2 = v1.view( 1, 2 )
		std.io.println( "sub={},{}", v2[0], v2[1] )
		var p = v1.pop_front( )
		std.io.println( "after_pop={},{}", p, v2[0] )
	endscope

	' Custom viewable class
	var seq = CustomSeq( )
	scope
		var cv = seq.view( 0, 3 )
		std.io.println( "custom={},{},{}", cv[0], cv[1], cv[2] )
	endscope

	' Fixed array view + remove_prefix / remove_suffix
	var fixed as Int64[const 5]
	fixed[0] = 6
	fixed[1] = 7
	fixed[2] = 8
	fixed[3] = 9
	fixed[4] = 10
	scope
		var fv = fixed.view( )
		fv.remove_prefix( 1 )
		fv.remove_suffix( 1 )
		std.io.println( "fixed={},{},{}", fv[0], fv[1], fv[2] )
	endscope

	' Non-escaping lambda capturing a view passed downward
	var b_arr = { 1, 2, 3, 4 } as Int64[]
	scope
		var v = b_arr.view( 1, 3 )
		var res = RunWith( function( ) SumView( v ) )
		std.io.println( "lambda={}", res )
		' Reading b_arr while v is active copies b_arr instead of moving it
		var copy = b_arr
		std.io.println( "copy={},{},{},{}", copy[0], copy[1], copy[2], v.back( ) )
	endscope

	' View of heap-allocated object elements (String[])
	var words = { "hello", "world", "long heap string here" } as String[]
	scope
		var wv = words.view( 1 )
		std.io.println( "heap={},{}", wv[0], wv[1] )
	endscope

	' Passing View as mutable parameter to pop_front
	scope
		var mv = nums.view( 1, 3 )
		var popped = PopOne( mv )
		std.io.println( "mut_param={} size_after={}", popped, mv.size( ) )
	endscope

	' scope/endscope runs RAII destructors deterministically
	scope
		var g = Guard( 1 )
		_ = g.id
	endscope
	std.io.println( "after_dtor=2" )

	' Multiple read-only views across nested scopes: inner view ends, outer view stays valid
	var m = { 1, 2, 3, 4 } as Int64[]
	scope
		var v1 = m.view( 0, 2 )
		var s0 = 0 as Int64
		var s1 = 0 as Int64
		scope
			var v2 = m.view( 2, 2 )
			s0 = v2[0]
			s1 = v2[1]
		endscope
		' v2 ended, v1 still works and m is still locked until outer endscope
		std.io.print( "multi={},{},{},{},{},", v1[0], v1[1], s0, s1, v1.front( ) )
	endscope
	m.append( 5 )
	std.io.println( "{}", m.size( ) )

	' User classes holding View / MutableView (virally non-escaping)
	var text = "hello"
	var out = { 1, 2, 3 } as Int64[]
	scope
		var p = Parser( text.view( ) )
		var c0 = p.next_char( )
		var c1 = p.next_char( )
		var w = Writer( out.mutable_view( 0, 2 ) )
		w.set_pair( 10, 20 )
		std.io.print( "parser={},{},{} ", c0, c1, p.input.size( ) )
	endscope
	std.io.println( "writer={},{},{}", out[0], out[1], out[2] )

	return 0
endfunction
