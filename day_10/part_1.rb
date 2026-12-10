require_relative "../utils/part"
require 'fc'
require 'set'

module Day10
  class Part1 < Part
    def call
      # Your code here
      result = @grids.map{|grid| solve(grid)}.inject(:*)
      puts "Result: #{result}"
    end

    def solve(grid)
      robots(grid).sum{|robot| path_finding(grid, robot)}
     
    end

    def robots(grid)
      bots = []
      grid.each.with_index do |row, y|
        row.each.with_index do |c, x|
          bots << [y, x] if c == "@"
        end
      end
      bots
    end

    def path_finding(grid, robot)
      seen = Set[]
      queue = FastContainers::PriorityQueue.new(:min)

      queue.push(robot, 0)

      while queue.size > 0
        dist = queue.top_key
        r, c = queue.pop
        next if seen.include?([r, c])
        seen << [r, c]

        return dist.to_i if grid[r][c] == "S"

        [[1, 0], [-1, 0], [0, 1], [0, -1]]
          .map{|(dr, dc)| [dr + r, dc + c]}
          .select{|(y, x)| grid[y][x] != "#"}   
          .each{|(y, x)| queue.push([y, x], dist + 1)}
      end
      0
    end

    def parse_input
      @grids = @paragraphs.map{|p| p.split("\n").map{|l| l.chars}}
    end
  end
end
