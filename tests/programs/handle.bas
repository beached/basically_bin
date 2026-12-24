' EXPECT: exit 0
' OUTPUT: at 5
' OUTPUT: moved at 5
' OUTPUT: made at 3
' OUTPUT: closed
' OUTPUT: in array at 2
' OUTPUT: in array at 4
' OUTPUT: closed early
' OUTPUT: copy at 0
' OUTPUT: original at 0
' OUTPUT: closed
' OUTPUT: closed
' OUTPUT: closed
' OUTPUT: closed
' A class holding a Handle can be moved but not copied.  Each file is closed
' exactly once
declare function tmpfile lib "c" ( ) as Handle
declare function fputs lib "c" ( text as CString, file as Handle ) as Int32
declare function ftell lib "c" ( file as Handle ) as Int64
declare function fclose lib "c" ( file as Handle ) as Int32

class TempFile
	private var file as Handle

	unsafe function TempFile( )
		file = tmpfile( )
		if is_null( file ) then
			precondition_violation( )
		endif
	endfunction

	unsafe function ~TempFile( )
		if not is_null( file ) then
			_ = fclose( file )
			std.io.println( "closed" )
		endif
	endfunction

	unsafe function write( text as String )
		_ = fputs( text, file )
	endfunction

	unsafe function Position( ) as Int64
		return ftell( file )
	endfunction

	' Takes the Handle, leaving a null one for the destructor
	unsafe function close( )
		var h = take( file )
		_ = fclose( h )
		std.io.println( "closed early" )
	endfunction
endclass

' Can be copied, as it says how: a new file
class Copyable
	private var file as Handle

	unsafe function Copyable( )
		file = tmpfile( )
	endfunction

	unsafe function Copyable( _ as Copyable )
		file = tmpfile( )
	endfunction

	unsafe function ~Copyable( )
		_ = fclose( file )
		std.io.println( "closed" )
	endfunction

	unsafe function Position( ) as Int64
		return ftell( file )
	endfunction
endclass

' Read-only: no copy
function Report( prefix as String, f as TempFile )
	std.io.println( "{}at {}", prefix, f.Position( ) )
endfunction

' Built where the caller wants it
function Make( text as String ) as TempFile
	var f = TempFile( )
	f.write( text )
	return f
endfunction

' Destroyed when it ends
function Scoped( )
	var made = Make( "abc" )
	Report( "made ", made )
endfunction

function Main( ) as Int32
	var a = TempFile( )
	a.write( "hello" )
	Report( "", a )
	var b = a
	Report( "moved ", b )
	Scoped( )
	var all as TempFile[]
	all.append( Make( "xy" ) )
	var later = Make( "abcd" )
	all.append( later )
	foreach f in all
		Report( "in array ", f )
	next
	all[0].close( )
	var one = Copyable( )
	var two = one
	std.io.println( "copy at {}", two.Position( ) )
	std.io.println( "original at {}", one.Position( ) )
	return 0
endfunction
