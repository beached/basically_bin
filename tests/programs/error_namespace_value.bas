' EXPECT: error geometry is a namespace.  Use a name in it, e.g. geometry.Name
namespace geometry
	const Sides = 4
endnamespace

function Main( args as String[] ) as Int32
	var g = geometry
	return 0
endfunction
