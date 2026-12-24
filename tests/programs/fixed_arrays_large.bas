' EXPECT: exit 7
' FLAGS: --stack-limit=0
' --stack-limit=0 allows any size on the stack
function Main( ) as Int32
	var big as UInt8[const 100_000]
	big[99_999] = 7
	return big[99_999] as Int32
endfunction
