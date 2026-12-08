require_relative "../utils/part"

module Day8
  class Part2 < Part
    def call 
      @start += 100000000000000

      result = (0...@length).map{|i| letter(i + @start)}.join("")
      puts "Result: #{result}"
    end

    def letter(index)
      i = index
      while i > @seed.length do
        n = group(i)
        l = @seed.length + n * (n + 1) / 2
        i = l - i + n
      end

      @seed[i-1]
    end

    def group(index)
      c = 2 * (index - @seed.length)
      r = Math.sqrt(4 * c + 1)
      out = (-1 + r)/2

      out.ceil
    end

   
    def parse_input
      @seed = @file_lines[0].split(": ").last
      @start = @file_lines[1].split(": ").last.to_i
      @length = @file_lines[2].split(": ").last.to_i
    end
  end
end
