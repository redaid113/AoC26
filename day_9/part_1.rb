require_relative "../utils/part"

module Day9
  class Part1 < Part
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
    DIR = {:up => [-1, 0], :down => [1, 0], :left => [0, -1], :right  => [0, 1]}
    CAN_GO = {
      "." => nil,
      "#" => [],
      "|" => [:up, :down],
      "-" => [:left, :right],
      "F" => [:down, :right],
      "7" => [:left,  :down],
      "L" => [:up, :right],
      "J" => [:left, :up]
    }


    def call
      fix
      result = score
      puts "Result: #{result}"
    end

    def fix
      queue = []

      @grid.each.with_index do |r, y| 
        r.each.with_index do |c, x| 
          queue << [y, x] if @grid[y][x] == nil
        end
      end

      while queue.length > 0
        r, c = queue.shift
        next unless value?(r, c, ".")

        # queue += [[r + 1, c], [r - 1, c], [r, c - 1], [r, c + 1]] if fix_simple(r, c)
      end

    end

    def fix_simple(r, c)
      p = possible(r, c)
      set(r, c, p[0]) if p.length == 1
      p.length == 1
    end

    def possible(r, c)
      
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
      @grid = @file_lines.map{|line| line.chars.map{|c| CAN_GO[c]} }
      @h = @grid.length
      @w = @grid[0].length
    end
  end
end
