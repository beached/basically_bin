' EXPECT: exit 0
' A condition that depends only on types discards the branch not taken without
' checking it.  Bits uses & and >>, which floats do not have, only for
' integers
function Bits( value )
	if value is Float32 or value is Float64 then
		return Int32( -1 )
	elseif not value is Int8 then
		var count = Int32( 0 )
		var rest = value
		while rest <> 0
			count = count + ( rest & 1 ) as Int32
			rest = rest >> 1
		wend
		return count
	endif
	return Int32( 8 )
endfunction

function Main( ) as Int32
	if Bits( UInt32( 7 ) ) <> 3 or Bits( 2.5 ) <> -1 or Bits( Int8( 1 ) ) <> 8 then
		return 1
	endif
	var x = Int32( 1 )
	if x is Int64 then
		return 2
	endif
	if not x is Int32 then
		return 3
	endif
	return 0
endfunction
