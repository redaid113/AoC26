require_relative "../utils/part"

module Day2
  class Part1 < Part

    WAYPOINTS = "roygbv".split("")

    def call
      cur = 0
      result = 0
      @instr.each do |c|
        n = WAYPOINTS.index(c)
        n += WAYPOINTS.length unless n > cur
        result += n - cur
        cur = n % WAYPOINTS.length
      end
      puts "Result: #{result}"
    end

    def parse_input
      @instr = @input.split("")
    end
  end
end
