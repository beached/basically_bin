' EXPECT: exit 0
' OUTPUT: 2 nothing
' OUTPUT: 5 false constant
' OUTPUT: 40
' OUTPUT: false 5
' OUTPUT: gone, a long enough name to be on the heap
' OUTPUT: 9
' OUTPUT: truetrue
' OUTPUT: false
' OUTPUT: falsetrue
' OUTPUT: free 1
' OUTPUT: replaced
' OUTPUT: took 2 false
' OUTPUT: free 3
' OUTPUT: cleared
' OUTPUT: {one, nothing, nothing}
' OUTPUT: deep Optional( of Optional( of String ) )
' OUTPUT: {1, 2}
' OUTPUT: free 2
' Optional( of T ): a value that can be absent
class Res
	private var h as Handle
	var id = 0 as Int32

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		std.io.println( "free {}", id )
	endfunction
endclass

class NoDefault
	var n as Int64

	function NoDefault( n as Int64 )
		self.n = n
	endfunction
endclass

class Settings
	var name as Optional( of String )
	var limit = std.some( 5 )
	var other as Optional( of NoDefault )
endclass

function Find( of T )( values as T[], wanted as T ) as Optional( of Int64 ) where std.refl.valid( std.refl.value( T ) = std.refl.value( T ) )
	for i = 0 to values.size( )
		if values[i] = wanted then
			return std.some( i )
		endif
	next
	return Optional( of Int64 )( )
endfunction

function Half( n as Int64 ) as Optional( of Int64 )
	if n % 2 = 0 then
		return std.some( n / 2 )
	endif
	return Optional( of Int64 )( )
endfunction

const Known = Half( 10 )
const Unknown = Half( 3 )
const Words = Optional( of String )( "constant" )

function Make( n as Int32 ) as Optional( of Res )
	return std.some( Res( n ) )
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", Find( { 4, 5, 6 }, 6 ), Find( { "a" }, "b" ) )
	std.io.println( "{} {} {}", Known.value( ), Unknown.has_value( ), Words.value( ) )
	std.io.println( "{}{}", Half( 8 ).value_or( 0 ), Half( 7 ).value_or( 0 ) )
	var s as Settings
	std.io.println( "{} {}", s.name.has_value( ), s.limit.value( ) )
	s.name = std.some( "a long enough name to be on the heap" )
	var t = s
	s.name.clear( )
	std.io.println( "{}, {}", s.name.value_or( "gone" ), t.name.value( ) )
	s.other = std.some( NoDefault( 9 ) )
	std.io.println( s.other.value( ).n as String )
	std.io.println( "{}{}", std.some( 1 ) = std.some( 1 ), std.some( 1 ) <> Optional( of Int64 )( ) )
	std.io.println( std.refl.valid( std.some( NoDefault( 1 ) ) = std.some( NoDefault( 1 ) ) ) as String )
	std.io.println( "{}{}", std.refl.copyable( Optional( of Res ) ), std.refl.copyable( Optional( of String ) ) )
	var r = Make( 1 )
	r = Make( 2 )
	std.io.println( "replaced" )
	var taken = r.take( )
	std.io.println( "took {} {}", taken.id, r.has_value( ) )
	r = Make( 3 )
	r.clear( )
	std.io.println( "cleared" )
	var many as Optional( of String )[]
	many.append( std.some( "one" ) )
	many.append( Optional( of String )( ) )
	many.resize( 3 )
	std.io.println( "{}", many )
	var nested = std.some( std.some( "deep" ) )
	std.io.println( "{} {}", nested.value( ).value( ), std.refl.typename( nested ) )
	var list = std.some( { 1, 2 } )
	std.io.println( list as String )
	return 0
endfunction
