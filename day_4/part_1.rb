require_relative "../utils/part"

module Day4
  class Part1 < Part
    def call
      result = @file_lines.sum{|b|min_instruction(b.chars)}
      puts "Result: #{result}"
    end

    def min_instruction(barcode)
      (1..barcode.length).each do |i|
        slices = barcode.each_slice(i).to_a.uniq
   
        last = slices.pop

        return i if slices.length == 0
        next if slices.reject{|s| s.include?("?")}.length > 1

        slices << last+slices.first[last.length..]

        return i if slices.combination(2).all?{|a, b| same?(a, b)}
      end
      
      barcode.length
    end

    def same?(r, p)
      r.each.with_index do |c, i|
        next if p[i] == "?" || c == "?"
        return false unless c == p[i]
      end

      true
    end
  end
end
