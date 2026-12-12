require_relative "../utils/part"
require  "set"
# For each simple map figure out the simple was though

module Day12
  class Part1 < Part
    Room = Struct.new('Room', :id, :recursive, :mundane, :doors, :m_paths)
    Path = Struct.new("Path", :from, :to, :length)
    DIRS =  { :up => [-1, 0], :down => [1, 0], :left => [0, 1], :right => [0, -1] }
    O_DIRS = {:up => :down, :down => :up}


    def call
      @rooms.each_value{|room| calc_mundane_paths(room)}
      p @rooms.first

      result = 0
      puts "Result: #{result}"
    end

    def path(id, dir, depth)
      @paths ||= {}
      return @paths[[id, dir, depth]] if @paths.has_key?([id,  dir, depth])

      ps = _paths(id, dir, depth)
      @paths ||= {}
      ps
    end

    def _paths(id, dir, depth)

    end

    def calc_mundane_paths(room)
      doors = {
        top(room.mundane) => :top, 
        bottom(room.mundane) => :bottom, 
        left(room.mundane) => :left,
        right(room.mundane) => :right
      }
      room.doors = doors.invert
      paths = {}
      doors.each{|(coord, id)| paths[id] = mundane_bfs(room.mundane, coord, id, doors)}
     
      room.m_paths = paths
  
    end

    def mundane_bfs(m, start, id,  doors)
      paths = []
      queue = [[start, 0]]
      seen = Set.new

      while queue.length > 0
        cur, dist = queue.shift
        if cur != start && doors.has_key?(cur)
          paths << Path.new(id, doors[cur],  dist)
          next
        end
        next if seen.include?(cur)
        seen << cur
        DIRS.values
          .map{|dir| [cur[0] + dir[0], cur[1] + dir[1]]}
          .select{|pos| in_bounds?(m, pos)}
          .select{|pos| m[pos[0]][pos[1]] == "."}
          .each{|pos| queue << [pos, dist+1]}
      end

      paths
    end
 
    def in_bounds?(m, pos) pos.all?{|x| x >= 0 && x < m.length} end
    def top(m) [0, m.first.index(".")] end
    def bottom(m) [m.length-1, m.last.index(".")] end
    def left(m) [m.transpose.first.index("."), 0] end
    def right(m) [m.transpose.last.index("."), m.length-1] end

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
      # Your code here
    end
  end
end
