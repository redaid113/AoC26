require_relative "../utils/part"
require 'fc'
require 'set'

module Day10
  class Part2 < Part
    DIRS = [[1, 0], [-1, 0], [0, 1], [0, -1]]
    def call
      result = @grids.map{|grid| solve(grid)}.inject(:*)
      puts "Result: #{result}"
    end

    def solve(grid)
      bots = robots(grid)
      shelters = bots.map{|bot| target(grid, bot)}
      path_finding(grid, bots, shelters)
    end

    def path_finding(grid, robots, shelters)
      seen = Set[]
      queue = FastContainers::PriorityQueue.new(:min)
      queue.push([robots, 0], heuristic(robots, shelters, 0))
      while queue.size > 0
        bots, dist = queue.pop
        next if seen.include?(bots)
        seen << bots

        return dist.to_i if bots.all?{|(r, c)| grid[r][c] == "S"}
        DIRS
          .map{|dir| bots.map{|bot| move_bot(grid, bot, dir)}}
          .each{|bs| queue.push([bs, dist + 1], heuristic(bs, shelters, dist))}
      end
      0
    end

    def move_bot(grid, bot, dir)
      r, c = bot.zip(dir).map(&:sum)
      return bot if grid[r][c] == "#"
      [r, c]
    end

    def heuristic(bots, shelters, dist)
      bots.zip(shelters).map{|(bot, shelter)| (bot[0] - shelter[0]).abs + (bot[1] - shelter[1]).abs}.max + dist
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

    def target(grid, robot)
      seen = Set[]
      queue = [robot]
      while queue.length > 0
        cur = queue.shift
        next if seen.include?(cur)
        next if grid[cur[0]][cur[1]] == "#"
        return cur if grid[cur[0]][cur[1]] == "S"
        seen << cur
        DIRS.each{|dir| queue << dir.zip(cur).map(&:sum)}
      end
    end

    def parse_input
      @grids = @paragraphs.map{|p| p.split("\n").map{|l| l.chars}}
    end
  end
end
