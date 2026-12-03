print("================================")
print("AoC 2026 - Day 03 - Foggy Forest")
print("----------- Part 1 -------------")

InputFile = 'input.txt'
File = io.open(InputFile)

ForestSize = 141
Forest = {}

I = 1
J = 1
Forest[1] = {}
repeat
    local c = File:read(1)
    if c == nil then
        break
    elseif c == '\n' then
        I = I+1
        Forest[I] = {}
        J = 1
    else
        Forest[I][J] = c
        J = J+1
    end
until c == nil
File:close()

NSquares = 0
Size = 1
repeat 
    I = 1
    repeat
        J = 1
        repeat
            local x1 = Forest[I][J]
            local x2 = Forest[I][J+Size]
            local y1 = Forest[I+Size][J]
            local y2 = Forest[I+Size][J+Size]
            if x1 == '#' and x2 == '#' and y1 == '#' and y2 == '#' then
                NSquares = NSquares + 1
            end
            J = J + 1
        until J+Size > ForestSize
        I = I + 1
    until I+Size > ForestSize
    Size = Size+1
until Size > 140

print("The total number of artificial squares in the forest is: " .. NSquares)
