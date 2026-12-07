require_relative "../utils/part"
require "set"

module Day6
  class Part2 < Part
    def call
      grid = rotation(square)

      x, y = pos(grid, "1")
      dx = 47 - x
      dy = 30 - y
      x1, y1 = pos(grid, "2026")

      xx = x1 + dx
      yy = y1 + dy
      result = "#{x1 + dx},#{y1 + dy}"

      puts "Result: #{result}"
    end

    def rotation(grid)
      4.times do

        x, y = pos(grid, "1")
        dx = 47 - x
        dy = 30 - y

        x2, y2, = pos(grid, "2")
        return grid if x2 + dx == 29 && y2 + dy == 59
        grid = rotate(grid)
      end

      grid = grid.transpose
      4.times do
        x, y = pos(grid, "1")
        dx = 47 - x
        dy = 30 - y

        x2, y2, = pos(grid, "2")
        return grid if x2 + dx == 29 && y2 + dy == 59
        grid = rotate(grid)
      end
      
      grid
    end

    def pos(grid, a)
      grid.each.with_index do |r, x|
        r.each.with_index do |c, y| 
          return [x, y] if a == c
        end
      end
    end

    def rotate(grid)
      grid.transpose.map(&:reverse)
    end

    def square
      corners = @lights.select{|k, v| v.length == 2}.keys
      top_left = corners.pop
      top_left_distances = bfs(top_left)
      size = Math.sqrt(@lights.length).to_i
      top_right = corners.find{|c| top_left_distances[c] == size -1}
      top_right_distances = bfs(top_right)

      grid = Array.new(size){ Array.new(size)}

      @lights.keys.each do |l|
        d1 = top_left_distances[l]
        d2 = top_right_distances[l]
        x = (d1 + d2 - size + 1)/2
        y = d1 - x
        grid[x][y] = l
      end
      
      grid
    end

    def bfs(a)
      dist = {}

      seen = Set.new
      queue = [[a, 0]]
      while queue.length > 0 do
        cur, d = queue.shift 

        dist[cur] ||= @lights.length
        dist[cur] = [dist[cur], d].min
        next if seen.include?(cur)
        seen << cur

        @lights[cur].each{|l| queue << [l, d+1]}

      end

      return dist
    end

    def show(grid)
      grid.each{|r| puts r.join(" ")}
    end

    def parse_input
      @lights = {}
      @file_lines.each do |line|
        a, bss = line.split("-")
        bs = bss.split(",")
        bs.each do |b|
          @lights[a] ||= []
          @lights[a] << b
          @lights[b] ||= []
          @lights[b] << a
        end
      end
    end
  end
end
