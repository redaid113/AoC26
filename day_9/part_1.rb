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
    INVERSE = {:up => :down, :down => :up, :left => :right, :right => :left}
    CAN_GO = {
      "." => [:up, :down, :left, :right],
      "#" => [],
      "|" => [:up, :down],
      "-" => [:left, :right],
      "F" => [:down, :right],
      "7" => [:down, :left],
      "L" => [:up, :right],
      "J" => [:up, :left]
    }


    def call
      fix

      puts possible(0, 1)
      num_to_letter
      display
      result = score
      puts "Result: #{result}"
    end

    def fix
      queue = []

      @grid.each.with_index do |r, y| 
        r.each.with_index do |c, x| 
          queue << [y, x] unless @grid[y][x].length == 0
        end
      end

      while queue.length > 0
        r, c = queue.shift
        next unless in_bounds?(r, c)
        p = possible(r, c)

        if p.length < @grid[r][c].length 
          puts "-----"
          puts "#{r}, #{c}"
          print   @grid[r][c]
          puts
          print p
          puts
          puts
          @grid[r][c] = p
          queue += [[r + 1, c], [r - 1, c], [r, c - 1], [r, c + 1]]
        end
      end

    end

    def fix_simple(r, c)
      p = possible(r, c)
      set(r, c, p[0]) if p.length == 1
      p.length == 1
    end

    def possible(r, c)
      DIR.filter{|d, (dr, dc)| include?(r + dr, c + dc, INVERSE[d])}.keys
    end

    def in_bounds?(r, c)
      r >= 0 && c >= 0 && r < @h && c < @w
    end
      
    def include?(r, c, d)
      return false unless in_bounds?(r, c) 
      @grid[r][c].include?(d)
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

    def num_to_letter
      go_can = CAN_GO.invert
      @grid.each.with_index do |r, y| 
        r.each.with_index do |c, x| 
          @grid[y][x] = go_can[c] || "."
        end
      end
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
