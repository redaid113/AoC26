require_relative "../utils/part"

module Day3
  class Part2 < Part
    def call
      result = 0
      @grid.each.with_index do |l, r|
        l.each.with_index do |v, c| 
          next unless v == "#"
          result += (1..l.length).sum{|i| squares(r, c, i)}
        end
      end
      puts "Result: #{result}"
    end

    def squares(r, c, i)
      (0..i-1).count do |ci|
        ri = i - ci

        tree?(r + ri, c + ci) && tree?(r - ci, c + ri) && tree?(r + ri - ci, c + ri + ci)
      end
    end

    def tree?(r, c)
      return false if r < 0 || c < 0 || r >= @grid.length || c >= @grid[r].length
      @grid[r][c] == "#" 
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
