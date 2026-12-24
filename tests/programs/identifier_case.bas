' EXPECT: exit 0
' Identifiers are case sensitive: these are all different.  Keywords are not
function value( ) as Int64
	return 1
endfunction

function Value( ) as Int64
	return 2
endfunction

FUNCTION Main( ) AS Int32
	var count = 10
	VAR Count = 20
	Var COUNT = 30
	if count + Count + COUNT <> 60 OR value( ) <> 1 or Value( ) <> 2 then
		return 1
	endif
	return 0
endfunction
