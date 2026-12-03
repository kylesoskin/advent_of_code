# file = "sample_input.txt"
file = "input.txt"
INPUT = File.read(file).lines.to_a.map{|d| d.chomp.chars}
TREE = ?#

def find_all_possible_to_right(row, x)
  row.each_index.select { |i| row[i] == TREE && i > x }
end 

def find_all_possible_diag(y, x)
  upper_bound = y-1
  possible_ups = []
  return possible_ups if upper_bound < 0
  return possible_ups unless INPUT[y][x] == TREE
  INPUT[0..y-1].each.with_index do |row, y|
    find_all_possible_to_right(row, x).each do |f|
      possible_ups << [y,f]
    end
  end
  possible_ups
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
def check_dist(p1,p2)
   Math.hypot(p2[0] - p1[0], p2[1] - p1[1])
end

def is_a_square?(pts)
  res = pts.map {|pt|
    other_pts = (pts - pt)
    dists = Set.new
    other_pts.each do |opt|
      dists << check_dist(pt,opt)
    end
    dists.sort
  }
  return res.uniq.count == 1
end

def check_for_other_two_diag_corners(y, x, second_corner, all_tree_pts)
  dist = check_dist([y,x],second_corner)
  look_at = all_tree_pts - [[y,x], second_corner]
  results = []
  look_at.each do |pt| 
    ndist = check_dist([y,x],pt)
    zdist = check_dist(second_corner,pt)
    results << pt if ndist == dist  || zdist == dist
  end
  return results
end
total = 0
# total regular squares
INPUT.each.with_index do |row, y|
  row.each.with_index do |value, x|
    possible_second_corners = find_all_possible_to_right(row, x)
    possible_second_corners.each do |second_corner|
      total += 1 if check_for_other_two_corners(y, x, second_corner)      
    end
  end
end

all_tree_pts = []
INPUT.each.with_index do |row, y|
  row.each.with_index do |value, x|
    all_tree_pts << [y, x] if value == TREE
  end
end

res = []
INPUT.each.with_index do |row, y|
  row.each.with_index do |value, x|
    possible_second_corners_diag = find_all_possible_diag(y, x)
    possible_second_corners_diag.each do |second_corner|
      other_possible_two_points = check_for_other_two_diag_corners(y, x, second_corner, all_tree_pts)   
      other_possible_two_points.combination(2).each do |p1,p2|
        res << [[y,x], second_corner, p1, p2]
      end
    end
  end
end

c = Set.new
res.each do |r|
  c << r.sort if is_a_square?(r)
end

puts "Diag: #{c.count}, Regular: #{total}, final: #{c.count + total}"