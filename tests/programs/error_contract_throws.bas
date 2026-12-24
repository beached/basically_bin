' EXPECT: error Pre and Post cannot call 'MayFail' because it can throw
function MayFail( x as Int64 ) as Boolean
	if x < 0 then
		throw "negative"
	endif
	return x > 0
endfunction

function CheckIt( x as Int64 ) as Int64
	Pre( MayFail( x ) )
	return x
endfunction

function Main( args as String[] ) as Int32
	return CheckIt( 1 ) as Int32
endfunction
