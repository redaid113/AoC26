require_relative "../utils/part"
require 'fc'
require  "set"
# For each simple map figure out the simple was though

module Day12
  class Part1 < Part
    Room = Struct.new('Room', :id, :recursive, :mundane, :m_paths)
    Path = Struct.new("Path", :from, :to, :length)
    DIRS =  { :up => [-1, 0], :down => [1, 0], :left => [0, -1], :right => [0, 1] }
    O_DIRS = {:up => :down, :down => :up, :left => :right, :right => :left}


    def call
      @rooms.each_value{|room| calc_mundane_paths(room)}
      
      t_paths = paths("T", :left, 8)
      result = t_paths.find{|p| p.to == :right}.length

      puts "Result: #{result}"
    end

    def paths(id, dir, depth)
      @paths ||= {}
      return @paths[[id, dir, depth]] if @paths.has_key?([id,  dir, depth])

      ps = _paths(id, dir, depth)
      @paths[[id, dir, depth]] = ps
      ps
    end

    def _paths(id, tdir, depth)
      return @rooms[id].m_paths[tdir] if depth == -1

      grid = @rooms[id].recursive
      start = @doors[tdir]
      queue = FastContainers::PriorityQueue.new(:min)
      queue.push([start, tdir], 0)
      seen = Set.new

      paths = []
      while queue.size > 0
        dist = queue.top_key.to_i
        cur, dir = queue.pop

   
        next if seen.include?(cur)
        seen << cur
        next unless in_bounds?(cur)
        cur_paths = paths(grid[cur[0]][cur[1]], dir, depth -1)
    

        cur_paths.each do |path|
          ncur = [cur[0] + DIRS[path.to][0], cur[1] + DIRS[path.to][1]]
          ndir = O_DIRS[path.to]
          ndist = dist + 1 + path.length

          if cur != start && @doors[path.to] == cur
            pp = paths.find{|p| p.to == path.to}
            if (pp)
              pp.length = [pp.length, ndist - 1].min
            else
              paths << Path.new(tdir, path.to, ndist - 1)
            end
            next
          end

          queue.push([ncur, ndir], ndist)
        end
         

      end

      paths
    end

    def calc_mundane_paths(room)
      paths = {}
      @doors.each{|(dir, coord)| paths[dir] = mundane_bfs(room.mundane, coord, dir)}
     
      room.m_paths = paths
    end

    def mundane_bfs(m, start, id)
      paths = [Path.new(id, id, 0)]
      queue = [[start, 0]]
      seen = Set.new

      while queue.length > 0
        cur, dist = queue.shift
        if cur != start && @doors.has_value?(cur)
          paths << Path.new(id, @doors.key(cur),  dist)
          next
        end
        next if seen.include?(cur)
        seen << cur
        DIRS.values
          .map{|dir| [cur[0] + dir[0], cur[1] + dir[1]]}
          .select{|pos| in_bounds?(pos)}
          .select{|pos| m[pos[0]][pos[1]] == "."}
          .each{|pos| queue << [pos, dist+1]}
      end

      paths
    end
 
    def in_bounds?(pos) pos.all?{|x| x >= 0 && x <= @last} end

    def parse_input
      bits =  @input.split("\n\n\n")
      @rooms = {}
      bits.each do |bit|
        room, recursive, mundane = bit.split("\n\n")
        id = room.gsub("Room ", "").gsub("\"", "").gsub(":", "")
        recursive = recursive.split("\n").map(&:chars)
        mundane = mundane.split("\n").map(&:chars)
        @rooms[id] = Room.new(id, recursive, mundane)
      end

      @last = @rooms["T"].mundane.length - 1
      half = @last / 2
      @doors = {
        :up => [0, half],
        :down => [@last, half],
        :left => [half, 0],
        :right => [half, @last]
      }
    end
  end
end
