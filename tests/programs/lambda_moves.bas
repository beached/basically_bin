' EXPECT: exit 0
' OUTPUT: made 1
' OUTPUT: kept 2
' OUTPUT: param 6
' OUTPUT: free 3
' OUTPUT: both 5
' OUTPUT: called 5
' OUTPUT: s is still here
' OUTPUT: 4 2 4
' OUTPUT: later 6
' OUTPUT: after
' OUTPUT: loop 11
' OUTPUT: free 11
' OUTPUT: loop 12
' OUTPUT: free 12
' OUTPUT: end
' OUTPUT: free 20
' OUTPUT: free 6
' OUTPUT: free 5
' OUTPUT: free 1
' OUTPUT: free 4
' OUTPUT: free 2
' Variables that move into a lambda that leaves the function
class Res
	private var h as Handle
	var id = 0 as Int32

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

class Job( of F )
	private var f as F[]

	function Job( work as F )
		f.append( work )
	endfunction

	function run( ) as Int32
		return f[0]( )
	endfunction
endclass

function Keep( of F )( f as F ) as Job( of F )
	return Job( of F )( f )
endfunction

function Make( n as Int32 )
	var r = Res( n )
	return function( ) as Int32
		return r.id
	endfunction
endfunction

function FromParam( r as Res )
	return Keep( function( ) as Int32
		return r.id * 2
	endfunction )
endfunction

function Compose( f, g )
	return function( )
		return f( ) + g( )
	endfunction
endfunction

function Call( f ) as Int32
	return f( )
endfunction

function Main( args as String[] ) as Int32
	var made = Make( 1 )
	std.io.println( "made {}", made( ) )
	var r = Res( 2 )
	var kept = Keep( function( ) as Int32
		return r.id
	endfunction )
	std.io.println( "kept {}", kept.run( ) )
	std.io.println( "param {}", FromParam( Res( 3 ) ).run( ) )
	var both = Compose( made, Make( 4 ) )
	std.io.println( "both {}", both( ) )
	var s = Res( 5 )
	std.io.println( "called " + Call( function( ) as Int32
		return s.id
	endfunction ) as String )
	std.io.println( "s is still here" )
	var total = 0 as Int32
	var words = { "a", "b" }
	var add = function( ) as Int32
		total = total + 1
		words.append( "c" )
		return words.size( ) as Int32
	endfunction
	_ = add( )
	std.io.println( "{} {} {}", add( ), total, words.size( ) )
	var t = Res( 6 )
	var later = function( ) as Int32
		return t.id
	endfunction
	var k2 = Keep( later )
	std.io.println( "later {}", k2.run( ) )
	var name = "before"
	var see = function( ) as String
		return name
	endfunction
	name = "after"
	std.io.println( see( ) )
	for i = 1 to 3
		var u = Res( ( i + 10 ) as Int32 )
		var j = Keep( function( ) as Int32
			return u.id
		endfunction )
		std.io.println( "loop {}", j.run( ) )
	next
	var maybe = Res( 20 )
	if args.size( ) > 100 then
		var gone = Keep( function( ) as Int32
			return maybe.id
		endfunction )
		_ = gone
	endif
	var o = std.some( function( ) as Int32
		return 9
	endfunction )
	_ = o
	std.io.println( "end" )
	return 0
endfunction
