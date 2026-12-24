' EXPECT: exit 0
' FLAGS: -fno-inline
import std.hash_map

function IsSorted( xs as Int64[] ) as Boolean
	for i = 1 to xs.size( )
		if xs[i - 1] > xs[i] then
			return false
		endif
	next
	return true
endfunction

function BinaryContains( xs as Int64[], target as Int64 ) as Boolean
	Pre( IsSorted( xs ), "array must be sorted" )
	var lo = 0
	var hi = xs.size( )
	while lo < hi
		var mid = lo + ( hi - lo ) / 2
		if xs[mid] = target then
			return true
		elseif xs[mid] < target then
			lo = mid + 1
		else
			hi = mid
		endif
	wend
	return false
endfunction

function Greet( name as String ) as String
	Pre( name <> "", "name cannot be empty" )
	Post( Result <> "" )
	return "hi " + name
endfunction

function StartsWithA( s as String ) as Boolean
	Pre( s.size( ) > 0 and s[0] = Char( "a" ) )
	return true
endfunction

function MustHave( map as std.HashMap( of String, Int64 ), key as String ) as Int64
	Pre( map.contains( key ), "missing key" )
	return map.value_or( key, -1 )
endfunction

function AllEven( xs as Int64[], i as Int64 ) as Boolean
	Pre( i >= 0 )
	if i >= xs.size( ) then
		return true
	endif
	if xs[i] % 2 <> 0 then
		return false
	endif
	return AllEven( xs, i + 1 )
endfunction

function SumEvens( xs as Int64[] ) as Int64
	Pre( AllEven( xs, 0 ) )
	var total = 0
	for i = 0 to xs.size( )
		total = total + xs[i]
	next
	return total
endfunction

function CheckedPositive( n as Int64 ) as Boolean
	Pre( n >= -100 )
	return n > 0
endfunction

function UsePositive( n as Int64 ) as Int64
	Pre( CheckedPositive( n ) )
	return n * 2
endfunction

function AlwaysBoxed( x as Int64 ) as Int64
	var b = std.Box( of Int64 )( x )
	return b.value( )
endfunction

function Main( ) as Int32
	var sorted = { 1, 3, 5, 7, 9 }
	if not BinaryContains( sorted, 5 ) or BinaryContains( sorted, 4 ) then
		return 1
	endif
	if Greet( "ada" ) <> "hi ada" then
		return 2
	endif
	if not StartsWithA( "apple" ) then
		return 3
	endif
	var map as std.HashMap( of String, Int64 )
	map["k"] = 99
	if MustHave( map, "k" ) <> 99 then
		return 4
	endif
	var evens = { 2, 4, 6 }
	if SumEvens( evens ) <> 12 then
		return 5
	endif
	if UsePositive( 7 ) <> 14 then
		return 6
	endif
	if AlwaysBoxed( 42 ) <> 42 then
		return 7
	endif
	return 0
endfunction
