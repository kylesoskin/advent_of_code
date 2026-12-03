# file = "sample_input.txt"
file = "input.txt"
input = File.read(file).lines.to_a.map{|d| d.chomp.chars}

input.each do |i|
  curr_pos = 0
  puts "Input: #{i}"
  l = "roygbv".chars.cycle.take(i.size * 6)
  target = i.shift
  total_moves = []
  first_move = true
  until target.nil? || target.size == 0    
    starting_pos = curr_pos.dup
    curr_pos += 1 until target == l[curr_pos]
    incr = (curr_pos - starting_pos)
    if first_move
      first_move = false
    else
      incr += 1
    end
    total_moves << incr
    target = i.shift
    curr_pos += 1
  end
  pp "Final: #{total_moves.sum}"
end


