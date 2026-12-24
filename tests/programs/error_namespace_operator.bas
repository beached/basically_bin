' EXPECT: error An OPERATOR must be global or in a CLASS, not in a namespace
namespace money
	class Cents
		var value = 0
	endclass

	operator +( a as money.Cents, b as money.Cents ) as money.Cents
		return a
	endoperator
endnamespace

function Main( args as String[] ) as Int32
	return 0
endfunction
