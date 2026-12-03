file = "sample_input.txt"
file = "input.txt"
input = File.read(file).lines.to_a.map{|d| d.chomp.chars}

SEED = "roygbv"
def walk(i)
  curr_pos = 1
  l = SEED.chars.cycle.take(i.size * 6)
  target = i.shift
  total_moves = []
  first_move = true
  until target.nil? || target.size == 0    
    starting_pos = curr_pos.dup
    curr_pos += 1 until target == l[curr_pos] || l[curr_pos].nil?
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
  return total_moves.sum + 1
end 

def rearrange(i)
  dupped = SEED.chars.map {|c| c * i.count(c)}.reject {|w| w.empty?}
  final = dupped.select {|v| v =~ /r/}
  SEED[1..-1].reverse.chars.each do |x|
    found = dupped.select {|v| v =~ /#{x}/} 
    final << found[0] unless found.empty?
  end
  final.join.chars
end

input.each do |i|
  rearrange = rearrange(i)
  puts "#{i.join} => #{rearrange.join} => #{walk(rearrange)}"
end


