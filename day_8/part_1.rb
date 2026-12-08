require_relative "../utils/part"

module Day8
  class Part1 < Part
    def call
      password = @seed
      i = 1
      while password.length < @start + @length 
        password = step(password, i)
        i += 1
      end

      result = password[(@start-1)...@start+@length-1]
      puts "Result: #{result}"
    end

    def step(word, n)
      word + word[(n-1)...(n*2-1)].reverse
    end

    def parse_input
      @seed = @file_lines[0].split(": ").last
      @start = @file_lines[1].split(": ").last.to_i
      @length = @file_lines[2].split(": ").last.to_i
    end
  end
end
