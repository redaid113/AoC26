require_relative "../utils/part"
require 'fc'
require 'set'

module Day10
  class Part2 < Part
    def call
      result = @grids.map{|grid| solve(grid)}.inject(:*)
      puts "Result: #{result}"
    end

    def solve(grid)
      path_finding(grid, robots(grid))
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

    def path_finding(grid, robots)
      seen = Set[]
      queue = FastContainers::PriorityQueue.new(:min)
      queue.push(robots, 0)
      while queue.size > 0
        dist = queue.top_key
        bots = queue.pop
        next if seen.include?(bots)
        seen << bots

        return dist.to_i if bots.all?{|(r, c)| grid[r][c] == "S"}
        [[1, 0], [-1, 0], [0, 1], [0, -1]]
          .map{|dir| bots.map{|bot| move_bot(grid, bot, dir)}}
          .each{|bs| queue.push(bs, dist + 1)}
      end
      0
    end

    def move_bot(grid, bot, dir)
      r, c = bot.zip(dir).map(&:sum)
      return bot if grid[r][c] == "#"
      [r, c]
    end

    def parse_input
      @grids = @paragraphs.map{|p| p.split("\n").map{|l| l.chars}}
    end
  end
end
