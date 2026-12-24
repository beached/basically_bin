' EXPECT: exit 0
' OUTPUT: by type:
' OUTPUT:   found here
' OUTPUT:   not found missing
' OUTPUT:   error bad key
' OUTPUT: rethrow:
' OUTPUT:   passing it on
' OUTPUT:   outer caught missing
' OUTPUT: finally:
' OUTPUT:   end returning
' OUTPUT:   finally after return
' OUTPUT:   got 5
' OUTPUT:   finally in loop 0
' OUTPUT:   finally in loop 1
' OUTPUT:   inner finally while leaving
' OUTPUT:   caught after finally
' OUTPUT: constructor:
' OUTPUT:   end member
' OUTPUT:   constructor failed
' OUTPUT: arguments:
' OUTPUT:   end argument
' OUTPUT:   caught
' OUTPUT: result:
' OUTPUT:   end result
' OUTPUT:   no result
' OUTPUT: in catch:
' OUTPUT:   first
' OUTPUT:   finally
' OUTPUT:   second
' OUTPUT: done
' OUTPUT:   end result
' Errors: catching by type, throwing again, FINALLY however a TRY is left, and
' what is destroyed as an error leaves
class Tracked
	var name = ""

	function Tracked( n as String )
		name = n
	endfunction

	function ~Tracked( )
		std.io.println( "  end {}", name )
	endfunction
endclass

class Fails
	var first = Tracked( "member" )

	function Fails( reason as String )
		throw reason
	endfunction

	function ~Fails( )
		std.io.println( "  never: the object was never made" )
	endfunction
endclass

class NotFound
	var key = ""

	function NotFound( k as String )
		key = k
	endfunction
endclass

function Lookup( key as String ) as Int64
	if key = "missing" then
		throw NotFound( key )
	elseif key = "bad" then
		throw ErrorType( "bad key" )
	endif
	return 1
endfunction

' Takes its argument, so the caller builds it one
function Keep( t as Tracked, n as Int64 ) as Int64
	t.name = t.name + " kept"
	return n
endfunction

function Built( fail as Boolean ) as Tracked
	var result = Tracked( "result" )
	if fail then
		throw 1
	endif
	return result
endfunction

function Catching( key as String )
	try
		_ = Lookup( key )
		std.io.println( "  found {}", key )
	catch( e as NotFound )
		std.io.println( "  not found {}", e.key )
	catch( e as ErrorType )
		std.io.println( "  error {}", e.message( ) )
	endtry
endfunction

function RethrowAll( ) as Int64
	try
		_ = Lookup( "missing" )
	catch
		std.io.println( "  passing it on" )
		throw
	endtry
	return 0
endfunction

function FinallyOnReturn( ) as Int64
	try
		var t = Tracked( "returning" )
		_ = t
		return 5
	finally
		std.io.println( "  finally after return" )
	endtry
endfunction

function Main( ) as Int32
	std.io.println( "by type:" )
	Catching( "here" )
	Catching( "missing" )
	Catching( "bad" )

	std.io.println( "rethrow:" )
	try
		_ = RethrowAll( )
	catch( e as NotFound )
		std.io.println( "  outer caught {}", e.key )
	endtry

	std.io.println( "finally:" )
	std.io.println( "  got {}", FinallyOnReturn( ) )
	for n = 0 to 3
		try
			if n = 1 then
				break
			endif
		finally
			std.io.println( "  finally in loop {}", n )
		endtry
	next
	try
		try
			_ = Lookup( "bad" )
		finally
			std.io.println( "  inner finally while leaving" )
		endtry
	catch( _ as ErrorType )
		std.io.println( "  caught after finally" )
	endtry

	std.io.println( "constructor:" )
	try
		var f = Fails( "constructor failed" )
		_ = f
	catch( e as String )
		std.io.println( "  {}", e )
	endtry

	std.io.println( "arguments:" )
	try
		_ = Keep( Tracked( "argument" ), Lookup( "missing" ) )
	catch( _ as NotFound )
		std.io.println( "  caught" )
	endtry

	std.io.println( "result:" )
	try
		var r = Built( true )
		_ = r
	catch( _ as Int64 )
		std.io.println( "  no result" )
	endtry
	var r = Built( false )
	_ = r

	std.io.println( "in catch:" )
	try
		try
			throw 1.5
		catch( _ as Float64 )
			std.io.println( "  first" )
			throw "second"
		finally
			std.io.println( "  finally" )
		endtry
	catch( e as String )
		std.io.println( "  {}", e )
	endtry
	std.io.println( "done" )
	return 0
endfunction
