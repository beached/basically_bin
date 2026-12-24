' EXPECT: exit 5
' FLAGS: -O2
' An error that is always thrown but caught gives no warning, though Main can
' also end with one that is not
function Check( n as Int64 )
	if n < 1 then
		throw ErrorType( "too small", 1 )
	endif
endfunction

function Main( args as String[] ) as Int32
	Check( args.size( ) )
	try
		Check( 0 )
	catch( _ as ErrorType )
		return 5
	endtry
	return 0
endfunction
