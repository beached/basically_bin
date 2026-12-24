' EXPECT: exit 0
' Constant CASE values: a jump table, with lists, ranges and DEFAULT
const Seven = Int32( 7 )

function Classify( n as Int32 ) as Int32
	switch n
	case 1, 2, 3
		return 10
	case 4 to 6
		return 20
	case Seven, -1
		return 30
	default
		return 40
	endswitch
endfunction

function Main( ) as Int32
	if Classify( 2 ) <> 10 or Classify( 5 ) <> 20 or Classify( 7 ) <> 30 then
		return 1
	endif
	if Classify( -1 ) <> 30 or Classify( 100 ) <> 40 then
		return 2
	endif
	return 0
endfunction
