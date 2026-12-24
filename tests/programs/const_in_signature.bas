' EXPECT: exit 0
' OUTPUT: 3 4 hi 3
' OUTPUT: 3
' OUTPUT: 2
const Width = 3
const Height = Width + 1
const Greeting = "hi"
const Primes = { 2, 3, 5 }

alias Row = Int64[const Width]

class Grid
    const Size = 2
    const Twice = Size * 2

    function Count(cells as Int64[const Size]) as Int64
        return cells.size()
    endfunction
endclass

function Show(
    row as Row,
    column as Int64[const Height],
    text as String = Greeting,
    last as Int64 = Primes[1]
)
    std.io.println("{} {} {} {}", row.size(), column.size(), text, last)
endfunction

function Copy(row as Row) as Int64[const Width]
    return row
endfunction

function Main( ) as Int32
    var row as Row
    var column as Int64[const Height]
    Show(row, column)
    std.io.println("{}", Copy(row).size())

    var grid as Grid
    var cells as Int64[const Grid.Size]
    std.io.println("{}", grid.Count(cells))
    return 0
endfunction
