require_relative "../utils/part"

module Day11
  class Part1 < Part
    def call
      acc = 2026
      eval(@input)
      result = acc
      puts "Result: #{result}"
    end
  end
end
