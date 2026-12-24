' EXPECT: exit 0
' FLAGS: -fno-inline
function StepUp( x as Int32 ) as Int32
	Pre( x >= 0 )
	Post( Result = x )
	Post( Result > 0 )
	x = x + 1
	return x
endfunction

function CountDown( n as Int32 ) as Int32
	Pre( n >= 0 )
	Post( Result = n )
	if n = 0 then
		return 0
	endif
	return CountDown( n - 1 ) + 1
endfunction

function SetOne( x as Int32 mutable )
	Post( x = 1 )
	x = 1
endfunction

function NextValue( n as Int32 mutable ) as Int32
	n = n + 1
	return n
endfunction

function Identity( n as Int32 const ) as Int32
	Pre( n > 0 )
	Post( Result = n )
	return n
endfunction

function Main( ) as Int32
	var x = Int32( 0 )
	SetOne( x )
	var y = StepUp( NextValue( x ) )
	if x <> 2 or y <> 3 then
		return 1
	endif
	return CountDown( y ) - Identity( 3 )
endfunction
