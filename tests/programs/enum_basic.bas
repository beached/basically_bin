' EXPECT: exit 0
' OUTPUT: comma comma
' OUTPUT: 3 300 -5
' OUTPUT: true false true
' OUTPUT: number
' OUTPUT: {number, plus, end_of_text}
' OUTPUT: Token( plus )
' OUTPUT: std.refl TokenKind 8
' OUTPUT: number true
' OUTPUT: plus
' OUTPUT: big 300

' Values are numbered from 0, each one more than the last
enum TokenKind as UInt8
	number
	plus

	comma ' a comment
	end_of_text
endenum

const base = 100
' An enum can be used before it is declared
const largest = Status.big

enum Status
	failed = -5
	ok ' -4
	flag = 1 << 4 | 3
	big = base * 3
endenum

class Token
	public var kind as TokenKind

	public function Token( k as TokenKind )
		kind = k
	endfunction

	operator as String
		return std.format( "Token( {} )", kind )
	endoperator
endclass

function After( kind as TokenKind ) as TokenKind
	return ( kind as Int32 + 1 ) as TokenKind
endfunction

function Defaulted( kind as TokenKind = TokenKind.plus ) as TokenKind
	return kind
endfunction

function Same( a, b ) as Boolean
	return a = b
endfunction

function Main( ) as Int32
	var kind = TokenKind.comma
	std.io.println( "{} {}", kind, kind as String )
	std.io.println( "{} {} {}", After( kind ) as Int32, Status.big as Int32, Status.failed as Int64 )
	std.io.println( "{} {} {}", kind = TokenKind.comma, Same( kind, TokenKind.plus ), kind > TokenKind.plus )
	' Without a value, a variable is the first one listed
	var first as TokenKind
	std.io.println( "{}", first )
	var kinds = { TokenKind.number, TokenKind.plus }
	kinds.append( TokenKind.end_of_text )
	std.io.println( "{}", kinds )
	std.io.println( "{}", Token( TokenKind.plus ) )
	std.io.println( "std.refl {} {}", std.refl.typename( TokenKind ), std.refl.bits( TokenKind ) )
	std.io.println( "{} {}", TokenKind( ), Status.ok as Int32 = -4 )
	std.io.println( "{}", Defaulted( ) )
	std.io.println( "{} {}", largest, largest as Int32 )
	return 0
endfunction
