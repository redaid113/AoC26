require_relative "../utils/part"

module Day9
  class Part2 < Part
    def call
      result = 0
      puts "Result: #{result}"
    end

    def solve
      # We have grid
      # DFS from [0, 0], [0, 1] to [1, 0]
      # Each step as to be valid
      # Check length of path is same as all non # count
      path = [[0, 0], [0, 1]]
      stack = [path]
      while stack.length > 0 do
        path = stack.pop
        r, c = path.last

        if @grid[r][c] != "."
          follow(path, r, c)
          stack.push(pat)
        else
          [[r + 1, c], [r - 1, c], [r, c - 1], [r, c + 1]]
        end
        
      end

    end

    def follow(path, r, c)

    end
   

    def fix
      queue = []

      @grid.each.with_index do |r, y| 
        r.each.with_index do |c, x| 
          queue << [y, x] if value?(y, x, ".")
        end
      end

      while queue.length > 0
        r, c = queue.shift
        next unless value?(r, c, ".")

        queue += [[r + 1, c], [r - 1, c], [r, c - 1], [r, c + 1]] if fix_simple(r, c)
      end

    end

    def fix_simple(r, c)
      p = possible(r, c)
      set(r, c, p[0]) if p.length == 1
      p.length == 1
    end

    def possible(r, c)
      arr = []

      if !bottom_blocked?(r, c) && !right_blocked?(r, c) && !left_connect?(r, c) && !top_connect?(r, c)
        arr << "F"
      end
      
      if !top_blocked?(r, c) && !right_blocked?(r, c) && !left_connect?(r, c) && !bottom_connect?(r, c)
        arr << "L"
      end
      
      if !bottom_blocked?(r, c) && !left_blocked?(r, c) && !right_connect?(r, c) && !top_connect?(r, c)
        arr << "7"
      end
      
      if !top_blocked?(r, c) && !left_blocked?(r, c) && !right_connect?(r, c) && !bottom_connect?(r, c)
        arr << "J"
      end
      
      if !left_blocked?(r, c) && !right_blocked?(r, c) && !bottom_connect?(r, c) && !top_connect?(r, c)
        arr << "-"
      end 
      
      if !bottom_blocked?(r, c) && !top_blocked?(r, c) && !left_connect?(r, c) && !right_connect?(r, c)
        arr << "|"
      end

      arr
    end

    def left_connect?(r, c)
      values?(r, c - 1, ["-", "F", "L"])
    end

    def right_connect?(r, c)
      values?(r, c + 1, ["-", "7", "J"])
    end

    def top_connect?(r, c)
      values?(r - 1, c, ["|", "F", "7"]) 
    end

    def bottom_connect?(r, c)
      values?(r + 1, c, ["|", "L", "J"])
    end

    def bottom_blocked?(r, c)
      blocked?(r + 1, c, ["-", "F", "7", "#"])
    end

    def top_blocked?(r, c)
      blocked?(r - 1, c, ["-", "L", "J", "#"])
    end

    def right_blocked?(r, c)
      blocked?(r, c + 1, ["|", "F", "L", "#"])
    end

    def left_blocked?(r, c)
      blocked?(r, c - 1, ["|", "7", "J", "#"])
    end

    def blocked?(r, c, values)
      return true unless in_bounds?(r, c)
      values.any?{|v| value?(r, c, v)}
    end

    def set(r, c, v)
      @grid[r][c] = v if value?(r, c, ".")
    end

    def in_bounds?(r, c)
      r >= 0 && c >= 0 && r < @h && c < @w
    end
      
    def values?(r, c, vs)
      vs.any?{|v| value?(r, c, v)}
    end

    def value?(r, c, v)
      return false unless in_bounds?(r, c) 
      @grid[r][c] == v
    end


    def score
      total = 0
      @grid.each.with_index do |r, y| 
        r.each.with_index do |c, x| 
          total += COST[c] * (1 + y + 1000 * x)
        end
      end
      total
    end


    COST = {
      "." => 0,
      "#" => 0,
      "|" => 2,
      "-" => 3,
      "F" => 5,
      "7" => 7, 
      "L" => 11,
      "J" => 13
    }

    def display
      puts
      @grid.each do |row|
        row.each do |c|
          print c
        end
        puts
      end
      puts
    end

    def parse_input
      @grid = @file_lines.map{|line| line.chars}
      @h = @grid.length
      @w = @grid[0].length
    end
  end
end
