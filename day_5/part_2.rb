require_relative "../utils/part"

module Day5
  class Part2 < Part
    def call
      @seen = {}
      last = 0
      result = 0
      i = 4
      loop do
        result = numbers("0", i).sum
        break if result == last
        i += 1
        last = result
      end

      puts "Result: #{result}"
    end

    def numbers(current, presses)
      return [] if current.length > 4
      return [current] if presses == 0
      
      return @seen[[current, presses]] if  @seen.has_key?([current, presses])
  
      nums = @buttons.map{|b| numbers(press(current.dup, b), presses-1)}.compact.flatten.uniq.map(&:to_i)
      @seen[[current, presses]] = nums

      nums
    end

    def press(current, button)
      case button.first
      when :bksp
        return "0" if current.length == 1
        return current.chop
      when :oct
        return current.to_i.to_s(8)
      when :mul
        return (current.to_i * button[1]).to_s
      when :div
        return (current.to_i / button[1]).floor.to_s
      when :chg
        return current.gsub(button[1], button[2])
      when :num
        return button[1] if current == "0"
        return current + button[1]
      end

      exit 1
    end

    def parse_input
      @buttons = @input.gsub("[", "").gsub("]", "").split(" ").map{|s| parse_button(s)}
    end

    def parse_button(s)
      if s == "bksp"
        return [:bksp]
      elsif s == "oct"
        return [:oct]
      elsif s[0] == "*"
        return [:mul, s[1].to_i]
      elsif s[0] == "/"
        return [:div, s[1].to_i]
      elsif s.include?("->")
        return [:chg, s[0], s[3]]
      else
        return [:num, s]
      end
    end
  end
end
