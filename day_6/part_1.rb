require_relative "../utils/part"
require "set"

module Day6
  class Part1 < Part
    def call
      corners = @lights.select{|k, v| v.length == 2}.keys

      distances = corners.map{|c| bfs(c)}

      list = distances.pop
      distances.each do |distance| 
        distance.each do |k, v|
          list.delete(k) if list[k] != v
        end
      end
      result = list.first.first
      puts "Result: #{result}"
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
