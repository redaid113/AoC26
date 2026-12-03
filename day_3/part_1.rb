require_relative "../utils/part"

module Day3
  class Part1 < Part
    def call
      result = 0
      @grid.each.with_index do |l, r|
        l.each.with_index do |v, c| 
          result += (1..(l.length-c)).count{|i| square?(r, c, i)}
        end
      end
      puts "Result: #{result}"
    end

    def square?(r, c, i)
      return false if r+i >= @grid.length
      
      @grid[r][c] == "#" && @grid[r][c + i] == "#" && @grid[r+i][c] == "#" && @grid[r+i][c+i] == "#"
    end

    def parse_input
      @grid = @file_lines.map(&:chars)
    end
  end
end
