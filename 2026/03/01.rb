# file = "sample_input.txt"
file = "input.txt"
INPUT = File.read(file).lines.to_a.map{|d| d.chomp.chars}
TREE = ?#

def vis_check(pts)
  pp pts
  d = Marshal.load(Marshal.dump(INPUT))
  pts.each do |y,x|
    next if d[y].nil?
    next if d[y][x].nil?
    d[y][x] = "X"
  end
  puts d.map(&:join)
end

def find_all_possible_to_right(row, x)
  row.each_index.select { |i| row[i] == TREE && i > x }
end 

def cords_all_different?(pts)
  pts.uniq.size == pts.size
end
def all_trees?(arr)
  arr.all?{|y,x| INPUT[y][x] == TREE rescue false}   
end

def valid_cords?(pts)
  pts.flatten.all? {|v| !v.nil? && v >= 0}
end

def check_for_other_two_corners(y, x, second_corner)
  down_y = y + (second_corner-x)
  pts = [[y,x], [y,second_corner], [down_y, x], [down_y, second_corner]]
  valid = valid_cords?(pts) && cords_all_different?(pts) && all_trees?(pts)
  return valid 
end

total = 0
INPUT.each.with_index do |row, y|
  row.each.with_index do |value, x|
    next if value != TREE
    possible_second_corners = find_all_possible_to_right(row, x)
    possible_second_corners.each do |second_corner|
      total += 1 if check_for_other_two_corners(y, x, second_corner)      
    end
  end
end
pp total
