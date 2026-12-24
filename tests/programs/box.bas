' EXPECT: exit 0
' OUTPUT: nothing 5 7
' OUTPUT: true false true false
' OUTPUT: 5 0
' OUTPUT: made 1, dropped 1, made 2, dropped 2
' OUTPUT: 3 2 1
' OUTPUT: 6 3 6
' OUTPUT: 42 nothing true
' OUTPUT: ada nothing
' OUTPUT: 1 false
' OUTPUT: dropped 9
' OUTPUT: a, b
' OUTPUT: 2 4
class Noisy
	private var id as Int64

	function Noisy( id as Int64 )
		self.id = id
		std.io.print( "made {}, ", id )
	endfunction

	function ~Noisy( )
		std.io.print( "dropped {}", id )
		if id = 1 then
			std.io.print( ", " )
		else
			std.io.println( "" )
		endif
	endfunction
endclass

' A list, whose nodes have the rest of it
class Node
	var value = 0
	var rest as std.Box( of Node )

	function Node( value as Int64 )
		self.value = value
	endfunction
endclass

class Tree
	var value = 1
	var left as std.Box( of Tree )
	var right as std.Box( of Tree )
endclass

function Grown( depth as Int64 ) as Tree
	var result as Tree
	result.value = depth
	if depth > 1 then
		result.left = std.box( Grown( depth - 1 ) )
	endif
	return result
endfunction

function Total( tree as Tree ) as Int64
	var total = tree.value
	if tree.left.has_value( ) then
		total = total + Total( tree.left.value( ) )
	endif
	if tree.right.has_value( ) then
		total = total + Total( tree.right.value( ) )
	endif
	return total
endfunction

' It cannot be copied, only moved
class Owner
	private var handle as Handle
	var id = 0

	function Owner( id as Int64 )
		self.id = id
	endfunction

	function ~Owner( )
		if id = 9 then
			std.io.println( "dropped 9" )
		endif
	endfunction
endclass

class Chain
	var owner as std.Box( of Owner )
	var rest as std.Box( of Chain )
endclass

function Answer( ) as std.Box( of Int64 )
	return std.box( 42 )
endfunction

function Name( known as Boolean ) as std.Box( of String )
	if known then
		return std.box( "ada" )
	endif
	return std.Box( of String )( )
endfunction

const answer = Answer( )
const known = Name( true )
const unknown = Name( false )

function Main( ) as Int32
	var empty as std.Box( of Int64 )
	var five = std.box( 5 )
	var other = five
	other = std.box( 7 )
	std.io.println( "{} {} {}", empty, five, other )
	std.io.println( "{} {} {} {}", five = std.box( 5 ), five = other, five <> empty, empty.has_value( ) )
	other = five
	std.io.println( "{} {}", other.take( ), other.value_or( 0 ) )

	var noisy = std.box( Noisy( 1 ) )
	noisy.clear( )
	noisy = std.box( Noisy( 2 ) )
	noisy.clear( )

	' Added at the front, then taken from it
	var list as std.Box( of Node )
	for n = 1 to 4
		var node = Node( n )
		node.rest = list
		list = std.box( node )
	next
	while list.has_value( )
		var node = list.take( )
		std.io.print( "{}", node.value )
		if node.rest.has_value( ) then
			std.io.print( " " )
		endif
		list = node.rest
	wend
	std.io.println( "" )

	' A copy has its own values
	var tree = Grown( 3 )
	var copy = tree
	copy.left.clear( )
	std.io.println( "{} {} {}", Total( tree ), Total( copy ), Total( Grown( 3 ) ) )

	std.io.println( "{} {} {}", answer, unknown, answer = Answer( ) )
	std.io.println( "{} {}", known, unknown )

	var chain as Chain
	chain.owner = std.box( Owner( 9 ) )
	std.io.println( "{} {}", 1, std.refl.copyable( Chain ) or std.refl.copyable( std.Box( of Chain ) ) or std.refl.copyable( std.Box( of Owner ) ) )
	chain.owner.clear( )

	var texts = std.box( { "a", "b" } )
	std.io.println( "{}, {}", texts.value( )[0], texts.value( )[1] )
	var boxes as std.Box( of Int64 )[]
	boxes.append( std.box( 2 ) )
	boxes.append( std.box( 4 ) )
	std.io.println( "{} {}", boxes[0], boxes[1] )
	return 0
endfunction
