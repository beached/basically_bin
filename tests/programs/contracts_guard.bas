' EXPECT: exit 0
' FLAGS: -fno-inline
function Checked( d as Int32 ) as Int32
	Pre( d <> 0 )
	Post( Result <> 0 )
	if d = 0 then
		return 0
	endif
	return d + 1
endfunction

function Guarded( d as Int32 ) as Int32
	if d = 0 then
		return 0
	endif
	var r = Checked( d )
	if r = 0 then
		return -12345
	endif
	return r - 2
endfunction

function Main( args as String[] ) as Int32
	return Guarded( args.size( ) as Int32 )
endfunction
