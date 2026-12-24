' EXPECT: exit 0
' OUTPUT: error file gone
' OUTPUT: text plain text
' IF e IS T gives an Any the type T in the true branch
function Fail( which as Int64 )
	if which = 1 then
		throw ErrorType( "file gone", 2 )
	endif
	throw "plain text"
endfunction

function Main( ) as Int32
	for which = 1 to 3
		try
			Fail( which )
		catch( e )
			if e is ErrorType then
				std.io.println( "error {}", e.message( ) )
			elseif e is String then
				std.io.println( "text {}", e )
			endif
		endtry
	next
	return 0
endfunction
