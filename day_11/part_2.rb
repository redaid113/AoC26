require_relative "../utils/part"

module Day11
  class Part2 < Part
    class Instruction
      def initialize(line)
        front, back = line.gsub("acc = ", "").split(" if acc ")

        @neg = front.include?(" - acc") ? -1 : 1
        @value = front.gsub(" - ", "").gsub(" + ", "").gsub("acc", "").to_i

        if back != nil
          @gt = back.include?(">")
          @c_value = back.gsub("> ", "").gsub("< ", "").to_i
        end
      end
      
      def solve(ranges)
        ranges.flat_map do |range|
          new_range = plus_range(range)
          next [new_range] if @gt.nil?

          new_range = evalute_new_range(new_range)

          range = evaluate_range(range)
          [new_range, range].compact
        end
      end

      def evalute_new_range(range)
        lo, hi = range.begin, range.end
        if @gt
          lo = [lo, @c_value + 1].max
        else
          hi = [hi, @c_value - 1].min
        end
        lo <= hi ? (lo..hi) : nil
      end

      def evaluate_range(range)
       lo, hi = range.begin, range.end
        if @gt
          hi = [hi, @c_value].min
        else 
          lo = [lo, @c_value].max
        end
        lo <= hi ? (lo..hi) : nil
      end

      def plus_range(range)
        a, b = plus(range.begin), plus(range.end)
        a <= b ? (a..b) : (b..a)
      end

      def plus(acc)
        (acc - @value) * @neg
      end
    end

    def call
      ranges = [2026..2026]
      @instructions.reverse_each do |instruction|
        ranges = compress(instruction.solve(ranges))
      end
      puts "Result: #{ranges.sum(&:size)}"
    end

    def compress(ranges)
      ranges.sort_by(&:begin).each_with_object([]) do |range, out|
        if out.any? && range.begin <= out.last.end + 1
          out[-1] = out.last.begin..[out.last.end, range.end].max
        else
          out << range
        end
      end
    end

    def parse_input
      @instructions = @file_lines.map{|line| Instruction.new(line)}
    end
  end
end
