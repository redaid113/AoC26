require_relative "../utils/part"

module Day1
  class Part1 < Part
    def call
      result = @nums.tally.max_by(3){|_,v| v}.map(&:first).inject(:*)
      puts "Result: #{result}"
    end

    def parse_input
      @nums = @file_lines.map(&:to_i)
    end
  end
end
