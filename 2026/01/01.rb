# file = "sample_input.txt"
file = "input.txt"
input = File.read(file).lines.to_a.map{|m| m.chomp.to_i}

# part 1 
pp input.tally.sort_by{|k,v| v}.last(3).map {|d| d.first}.inject(:*)
# 289762200

# part 2
pp input.tally.sort_by{|k,v| v}.first(3).map {|d| d.first}.inject(:*)
# 67156852