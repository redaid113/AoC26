require_relative "../utils/part"
require 'matrix'

module Day7
  class Part2 < Part
    def call
      result = []

      m = Matrix.rows(@matrix)
      v = Vector.elements(@vector)
      solution = m.lup.solve(v)
      puts solution

      result = solution[id("X")]

      puts "Result: #{result}"
    end

    def parse_input
      # A is at 10606,13707
      # B is +17,-161 from A
      # D is between E and B
      @keys = []
      locations = []
 
      @file_lines.each do |line|
        if line.include?(" at ") 
          letter, other = line.split(" is at ")
          x, y = other.split(",").map(&:to_i)

          locations << [:at, letter, x, y]
          @keys << letter
        elsif line.include?(" from ")
          front, l = line.split(" from ")
          letter, cords = front.split(" is ")
          dx, dy = cords.split(",").map(&:to_i)

          locations << [:from, letter, l, dx, dy]
          @keys << letter
          @keys << l
        else
          letter, other = line.split(" is between ")
          la, lb = other.split(" and ")

          locations << [:between, letter, la, lb]
          @keys << letter
          @keys << la
          @keys << lb
        end
      end
      @keys = @keys.uniq.sort

      @matrix = []
      @vector = []


      locations.each do |location|
        row = Array.new(@keys.length) {0}
        @matrix << row
        case location.shift
        when :at
          letter, x, y = location
          i = id(letter)

          row[i] = 1
          @vector << [x, y]
        when :from
          letter, l, dx, dy = location
          i1 = id(letter)
          i2 = id(l)

          row[i1] = 1
          row[i2] = -1
          @vector << [dx, dy]
        when :between
          letter, la, lb = location
          i1 = id(letter)
          i2 = id(la)
          i3 = id(lb)

          row[i1] = 2
          row[i2] = -1
          row[i3] = -1

          @vector << [0, 0]
        end
      end

      print @matrix
      print @vector
    end

 

    def id(k)
      @keys.index(k) 
    end
  end
end
