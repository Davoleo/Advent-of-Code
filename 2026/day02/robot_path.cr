puts "======================================"
puts "Day 02 - Fulminating Farmland - Part 1"
puts "--------------------------------------"

command_list = File.read("input.txt")

seq = ['r', 'o', 'y', 'g', 'b', 'v']
# we start from red
cindex = 0
total_walked = 0

command_list.chars.each() do |char|
    if char == '\n'
      break
    end
    tile_i = seq.index(char).not_nil!
    distance = tile_i - cindex
    if distance <= 0
        distance += 6   # make sure distance is positive
    end
    cindex = (cindex + distance) % 6    # increase circular index modulo 6


    total_walked += distance
    # in case the next waypoint is of the same type as the current one bump the walked distance by 6
    puts "new tile stop: " + cindex.to_s + " type: " + seq[cindex]
end

puts "the robot walked " + total_walked.to_s + " tiles."
puts "-------------------------------------------------"
puts "Part 2"
puts "-------------------------------------------------"

total_max_distance = 0

seq = ['o', 'y', 'g', 'b', 'v', 'r']

prev_char = 'r'
seq.reverse_each() do |char|
    ccount = command_list.count(char)

    if (ccount != 0)
        if total_max_distance == 0
            total_max_distance = 6*ccount
            puts "adding " + (6*ccount).to_s + " as initalization"
        else
            tile_i = seq.index(char).not_nil!
            prev_tile_i = seq.index(prev_char).not_nil!
            distance = (tile_i - prev_tile_i)+6
            total_max_distance += distance
            total_max_distance += (ccount-1)*6
            puts "adding " + distance.to_s + " as transition"
            puts "adding " + ((ccount-1)*6).to_s + " as streamline"
        end

        prev_char = char
    end
end
    

puts "the max distance the robot can walk with the given sequence is: " + total_max_distance.to_s
puts "====================================================================================="