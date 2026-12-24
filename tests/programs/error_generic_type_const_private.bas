' EXPECT: error CONST Square.secret is PRIVATE to CLASS Square
' A private constant is private through a type parameter too
class Square
	private const secret = 1
endclass

function Read( of T )( value as T ) as Int64
	return T.secret
endfunction

function Main( args as String[] ) as Int32
	std.io.println( "{}", Read( Square( ) ) )
	return 0
endfunction
