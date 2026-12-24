' EXPECT: error In Main: TempFile[] cannot be copied, as its member file is a Handle.  all is used again later, so it is not moved
declare function tmpfile lib "c" ( ) as Handle
declare function fclose lib "c" ( file as Handle ) as Int32

class TempFile
	private var file as Handle

	unsafe function TempFile( )
		file = tmpfile( )
	endfunction

	unsafe function ~TempFile( )
		_ = fclose( file )
	endfunction

	unsafe function is_open( ) as Boolean
		return not is_null( file )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var all as TempFile[]
	var copy = all
	return all.size( ) as Int32
endfunction
