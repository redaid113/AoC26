require_relative "../utils/part"

module Day4
  class Part1 < Part
    def call
      result = @file_lines.sum{|b|min_instruction(b.chars)}
      puts "Result: #{result}"
    end

    def min_instruction(barcode)
      options = fill_in_blanks(barcode)
      m = options.map{|o| min_repeat(o)}.min
      m
    end

    def min_repeat(barcode)
      (1..barcode.length).each do |i|
        slices = barcode.each_slice(i).to_a
        last = slices.pop
        next unless slices.uniq.length == 1
        
        return i if slices[0].join("").start_with?(last.join("")) 
      end
      barcode.length
    end

    def fill_in_blanks(barcode)
      return [barcode] unless barcode.include?("?")

      colours = contained_colours(barcode)
      
      codes = []
      queue = [barcode]
      while queue.length > 0 do
        cur = queue.shift
        if !cur.include?("?")
          codes << cur
          next
        end

        i = cur.index("?")
        f = cur[...i]
        b = cur[i+1..]

        colours.each{|c| queue << (f + [c] + b).compact}
      
      end

      codes
    end

    def contained_colours(barcode)
      options = barcode.reject{|c| c=="?"}.uniq
      return ["r"] if options.length == 0
      
      options
    end

    def parse_input
      # Your code here
    end
  end
end
