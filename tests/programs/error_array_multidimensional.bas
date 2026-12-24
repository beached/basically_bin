' EXPECT: error append( ) needs a one dimensional array, not a Float64[,]
' Only a one dimensional array has an end to add to
function Main( args as String[] ) as Int32
	var m = Float64[3, 4]
	m.append( 1.0 )
	return 0
endfunction
