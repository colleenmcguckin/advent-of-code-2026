require 'pry'
input = 'googgrgorgvogbbgvgrgbogrvrbgogrgbvgovorbggogrvgvorogroogrorggovvbrggobogogoorovorgoovoooorvgvgbbovggbgrrggorgvorrbrvogrbgbrrobvvggbogoggrbgooggbvrborgvogbbobboogooororrggoobbrooogovggbgovgooobooggobrvobgoovvgbogboovvggogoggboobggobrobgrroobovrbvborbogovvroogbggvbbbggovobgbbrrvrbvvoovbgbgbggobvbbgggbrgogoroooooovrrgbrobggvroggbggorogbrgrogooroggbvorgggbvvorggoboooboogrvggggbovogvvbggrgovgggggvrrgoovgrrrbvvrggovgggoggbobborgvvgogrgoogogroovgggrgggoorgvogrgovgoggrggrgvooggoovobbgbbvvovgvbgbrovorogvobbborgogggrborbbvgbbvvgoovggvgbrgobbrbogbobbrvgrgvrovvvbbvvgvgboooggvrrvggogbogbgrooogoobvrbovgggbgvbvvgoovrggorgggvooggoovbgoobrbovrgobgbbrvgovrgbogobgobrrvvgvrvrboroobbrvvgrovobbgoogbrrggbggbgrbrbobggvovbgggovvgvoooggvobvgbvgrgbgbgboogobogggrobgovgovgvorogggrrbroggogrgrobrggovoggorrrbrgrgggbovvgvbroggrvgogoboogoogbvbobobbgborgggvbgoogbvgbgobvroovogobovgbvrbbbbrbgogggbbvvrgbrooovbvbbrggrobvgorogvgrgobogbrvggrrbrvbggbvoggvgrrrobb'

WAYPOINTS = 'roygbv'.chars

TestCase = Struct.new(:program, :expected, keyword_init: true )

test_cases = [
#   TestCase.new(program: 'ro', expected: 1),
#   TestCase.new(program: 'ry', expected: 2),
#   TestCase.new(program: 'rg', expected: 3),
#   TestCase.new(program: 'rb', expected: 4),
#   TestCase.new(program: 'rv', expected: 5),
#   TestCase.new(program: 'rr', expected: 6),
#
#   TestCase.new(program: 'oy', expected: 1),
#   TestCase.new(program: 'og', expected: 2),
#   TestCase.new(program: 'ob', expected: 3),
#   TestCase.new(program: 'ov', expected: 4),
#   TestCase.new(program: 'or', expected: 5),
#   TestCase.new(program: 'oo', expected: 6),
#
#   TestCase.new(program: 'yg', expected: 1),
#   TestCase.new(program: 'yb', expected: 2),
#   TestCase.new(program: 'yv', expected: 3),
#   TestCase.new(program: 'yr', expected: 4),
#   TestCase.new(program: 'yo', expected: 5),
#   TestCase.new(program: 'yy', expected: 6),
#
#   TestCase.new(program: 'gb', expected: 1),
#   TestCase.new(program: 'gv', expected: 2),
#   TestCase.new(program: 'gr', expected: 3),
#   TestCase.new(program: 'go', expected: 4),
#   TestCase.new(program: 'gy', expected: 5),
#   TestCase.new(program: 'gg', expected: 6),
#
#   TestCase.new(program: 'bv', expected: 1),
#   TestCase.new(program: 'br', expected: 2),
#   TestCase.new(program: 'bo', expected: 3),
#   TestCase.new(program: 'by', expected: 4),
#   TestCase.new(program: 'bg', expected: 5),
#   TestCase.new(program: 'bb', expected: 6),
#
#   TestCase.new(program: 'vr', expected: 1),
#   TestCase.new(program: 'vo', expected: 2),
#   TestCase.new(program: 'vy', expected: 3),
#   TestCase.new(program: 'vg', expected: 4),
#   TestCase.new(program: 'vb', expected: 5),
#   TestCase.new(program: 'vv', expected: 6),

  TestCase.new(program: 'obbvb', expected: 16),
  TestCase.new(program: 'roygbv', expected: 11),
  TestCase.new(program: 'vbgyor', expected: 30),
  TestCase.new(program: 'vvvvvv', expected: 35)
]

def distance_between(a, b)
  idx_a = WAYPOINTS.index(a)
  idx_b = WAYPOINTS.index(b)
  if idx_a < idx_b
    idx_b - idx_a
  elsif idx_a > idx_b
    WAYPOINTS.count - idx_a + idx_b
  else # idx_a == idx_b
    WAYPOINTS.count
  end
end

def total_distance(program)
  # we always start at "r", regardless of the first waypoint of the program.
  program.prepend("r")
  distance = 0
  program.chars.each_cons(2) do |waypoint_pair|
    pair_distance = distance_between(waypoint_pair.first, waypoint_pair.last)
    distance += pair_distance
  end

  distance
end

# test_cases.each do |tc|
#   puts tc.inspect
#   result = total_distance(tc.program)
#   puts [tc.program, tc.expected, result, tc.expected == result ? 'pass' : 'fail'].inspect
# end

puts total_distance(input)

ReorderTestCase = Struct.new(:program, :reordered_program, :expected, keyword_init: true )

reorder_test_cases = [
  ReorderTestCase.new(program: 'rybryb', reordered_program: 'rrbbyy', expected: 32),
  ReorderTestCase.new(program: 'vrvbvg', reordered_program: 'rvvvbg', expected: 33),
  ReorderTestCase.new(program: 'groovyyoyo', reordered_program: '', expected: 55),
  ReorderTestCase.new(program: 'roygbvroygbvroygbv', reordered_program: '', expected: 103),
]

def reorder(program)
  counts = program.chars.tally
  str = ""
  waypoint = "r"
  counts.size.times do |_|
    counts[waypoint].times { |_| str <<  waypoint }
    waypoint = farthest_from(waypoint, counts.keys)
  end

  str
end

def farthest_from(waypoint, valid_waypoints)
  filtered_waypoints = WAYPOINTS.select { |w| valid_waypoints.include?(w) }
  waypoint_idx = filtered_waypoints.index(waypoint)
  filtered_waypoints.rotate(waypoint_idx).last
end

# reorder_test_cases.each do |tc|
#   puts tc.inspect
#   result = reorder(tc.program)
#   puts "reordering results", [tc.program, tc.reordered_program, result, tc.reordered_program == result ? 'pass' : 'fail'].inspect
#   distance = total_distance(result)
#   puts "distance results", [tc.program, tc.expected, distance, tc.expected == distance ? 'pass' : 'fail'].inspect
# end

puts total_distance(reorder(input))
