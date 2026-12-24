' EXPECT: exit 0
' OUTPUT: known 10 1
' OUTPUT: running 10 2
' OUTPUT: known 15 3
' OUTPUT: known 6 4
' OUTPUT: known 10 5
' OUTPUT: known 10 1
' OUTPUT: made known 4, made running 4
' OUTPUT: called known 3, called running 3
' OUTPUT: a: 1 two 2.5
' OUTPUT: b: 1 two
' OUTPUT: known x, running x
' CONST parameters of member functions: a call with a constant gets a version
' made for it, which can still use and change self
class Scaler
	var calls = 0
	private var base = 2

	function Times( factor as Int64 const ) as String
		calls = calls + 1
		if std.refl.can_evaluate( factor ) then
			var values as Int64[const factor]
			return "known " + ( values.size( ) * base ) as String + " " + calls as String
		endif
		return "running " + ( factor * base ) as String + " " + calls as String
	endfunction

	' Calls on self, with its own constant
	function Three( ) as String
		base = 5
		var text = Times( 3 )
		base = 2
		return text
	endfunction

	' The parameter is a constant in the version made for it, so it is one here
	function Pass( factor as Int64 const ) as String
		return self.Times( factor )
	endfunction
endclass

class Made
	var text = ""

	function Made( size as Int64 const )
		if std.refl.can_evaluate( size ) then
			text = "made known " + size as String
		else
			text = "made running " + size as String
		endif
	endfunction
endclass

class Caller
	operator ()( n as Int64 const ) as String
		if std.refl.can_evaluate( n ) then
			return "called known " + n as String
		endif
		return "called running " + n as String
	endoperator
endclass

' With untyped parameters and a pack
class Joiner
	function Join( name as String const, first, ...rest ) as String
		var text = "?"
		if std.refl.can_evaluate( name ) then
			const label = name + ":"
			text = label
		endif
		text = text + " " + first as String
		foreach value in rest
			text = text + " " + value as String
		next
		return text
	endfunction
endclass

' The same name as a member function's
function Which( text as String const ) as String
	if std.refl.can_evaluate( text ) then
		return "known " + text
	endif
	return "running " + text
endfunction

class Namesake
	function Which( text as String const ) as Int64
		return text.size( )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var s as Scaler
	var five = 5
	const three = 3
	std.io.println( s.Times( 5 ) )
	std.io.println( s.Times( five ) )
	std.io.println( s.Three( ) )
	std.io.println( s.Times( three ) )
	std.io.println( s.Pass( 5 ) )
	' Another object uses the same version
	var other as Scaler
	std.io.println( other.Times( 5 ) )
	var four = 4
	std.io.println( "{}, {}", Made( 4 ).text, Made( four ).text )
	var c as Caller
	std.io.println( "{}, {}", c( 3 ), c( args.size( ) + 2 ) )
	var j as Joiner
	std.io.println( j.Join( "a", 1, "two", 2.5 ) )
	std.io.println( j.Join( "b", 1, "two" ) )
	var n as Namesake
	_ = n.Which( "abc" )
	var x = "x"
	std.io.println( "{}, {}", Which( "x" ), Which( x ) )
	return 0
endfunction
