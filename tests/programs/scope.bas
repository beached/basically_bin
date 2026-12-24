' EXPECT: exit 0
' OUTPUT: sibling=10 sibling2=hello
' OUTPUT: enter inner
' OUTPUT: ~1
' OUTPUT: ~2
' OUTPUT: ~3
' OUTPUT: after nested
' OUTPUT: loop i=0
' OUTPUT: ~10
' OUTPUT: loop i=1
' OUTPUT: ~11
' OUTPUT: ~20
' OUTPUT: ret=42
' OUTPUT: ~30
' OUTPUT: ~31
' OUTPUT: caught=boom
' OUTPUT: fn Scope ok

class Trace
	var id = 0
	function Trace( n as Int64 )
		id = n
	endfunction
	function ~Trace( )
		std.io.println( "~{}", id )
	endfunction
endclass

function EarlyReturn( ) as Int64
	scope
		var t = Trace( 20 )
		_ = t.id
		return 42
	endscope
endfunction

function Scope( )
	std.io.println( "fn Scope ok" )
endfunction

function Main( ) as Int32
	' Sibling scopes can reuse the same variable name with different types
	scope
		var x = 10
		std.io.print( "sibling={} ", x )
	endscope
	scope
		var x = "hello"
		std.io.println( "sibling2={}", x )
	endscope

	' Nested scopes run destructors in reverse order at each endscope
	scope
		var a = Trace( 3 )
		scope
			var b = Trace( 2 )
			scope
				var c = Trace( 1 )
				std.io.println( "enter inner" )
				_ = c.id
			endscope
			_ = b.id
		endscope
		_ = a.id
	endscope
	std.io.println( "after nested" )

	' continue and break inside a scope run its destructors
	for i = 0 to 3
		scope
			var t = Trace( 10 + i )
			std.io.println( "loop i={}", i )
			_ = t.id
			if i = 0 then
				continue
			endif
			if i = 1 then
				break
			endif
		endscope
	next

	' return inside a scope runs its destructors
	std.io.println( "ret={}", EarlyReturn( ) )

	' throw inside nested scopes runs destructors before catch
	try
		scope
			var outer = Trace( 31 )
			scope
				var inner = Trace( 30 )
				_ = inner.id
				_ = outer.id
				throw "boom"
			endscope
		endscope
	catch( e as String )
		std.io.println( "caught={}", e )
	endtry

	' A function named Scope( ) still works
	Scope( )
	return 0
endfunction
