# file = 'sample_input.txt'
file = 'input.txt'
input = File.read(file).lines.to_a.map { |l| l.chomp.chars }

DEBUG = false
WILDCARD = '?'

def repeat_til_length(sub, size)
  final = ''
  final.concat(sub) until final.size > size
  ret = final[0..size - 1]
  pp ['Generating', sub, size, ret.chars] if DEBUG
  ret.chars
end

def char_blend(s, t)
  s = s.chars
  t = t.chars
  s.map.with_index { |c, i| [c, t[i]].uniq }.each { |a| a.delete('.') }.all? { |v| v.size < 2 }
end

def matches(s, oline)
  return false if s == WILDCARD

  if oline.any? { |v| v == WILDCARD } || s.any? { |v| v == WILDCARD }
    s = s.join.gsub(WILDCARD, '.')
    t = oline.join.gsub(WILDCARD, '.')
    /#{s}/ =~ t || /#{t}/ =~ s || char_blend(s, t)
  else
    s == oline
  end
end

def find_shortest(oline)
  found = false
  res = nil
  (1..oline.size).each do |window|
    next if found

    line = Marshal.load(Marshal.dump(oline))
    possible_substrings = []
    possible_substrings << line.shift(window) until line.empty?
    possible_substrings.each do |sub|
      next if found
      next if sub == [WILDCARD]
      next if sub.all? { |v| v == WILDCARD }
      next if sub.size < (oline.uniq - [WILDCARD]).size

      pp ['trying', sub.join, sub.size] if DEBUG
      next unless possible_substrings.all? do |c|
        c.size < window || matches(repeat_til_length(c.join, oline.size), oline)
      end

      pp ['found', sub.join] if DEBUG
      res = sub
      found = true
    end
  end
  res
end

chars_needed = []
input.each do |line|
  pp "== #{line.join} ==" if DEBUG
  chars_needed << if line.uniq == [WILDCARD]
                    1
                  else
                    find_shortest(line).size
                  end
  pp chars_needed if DEBUG
  gets if DEBUG
end
puts chars_needed.sum
