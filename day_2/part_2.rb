require_relative "../utils/part"

module Day2
  class Part2 < Part

    WAYPOINTS = "roygbv".split("")

    def call
      cur = 0
      result = 0
      @input.length.times do
        c = @tally.select{|k, v| v > 0}.keys.max_by{|k| dist(cur, k)}
        @tally[c] -= 1
        
        n = dist(cur, c)
        result += n 
        cur = WAYPOINTS.index(c)
      end
      puts "Result: #{result}"
    end

    def dist(cur, c)
      n = WAYPOINTS.index(c)
      n += WAYPOINTS.length unless n > cur
      n - cur
    end

    def parse_input
      @tally = @input.split("").tally
    end
  end
end
