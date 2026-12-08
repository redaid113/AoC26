require_relative "../utils/part"

module Day7
  class Part1 < Part
    def call
      return
      result = where_is("SHOVEL").join(",")
      puts "Result: #{result}"
    end

    def where_is(name)
      @it_is ||= {} 
      return @it_is[name] if @it_is.has_key?(name)

      place = find_it(name)
      @it_is[name] = place

      place
    end

    def find_it(name)
      location = @locations[name]
      case location.first
      when :at
        return location[1..2]
      when :from
        from = where_is(location[1])
        return [from[0] + location[2], from[1] + location[3]]
      when :between
        a = where_is(location[1])
        b = where_is(location[2])
        return [(a[0]+b[0])/2, (a[1]+ b[1])/2]
      end
    end

    

    def parse_input
      # A is at 10606,13707
      # B is +17,-161 from A
      # D is between E and B
      @locations = {}
      @file_lines.each do |line|
        if line.include?(" at ") 
          letter, other = line.split(" is at ")
          x, y = other.split(",").map(&:to_i)
          @locations[letter] = [:at, x, y]
        elsif line.include?(" from ")
          front, l = line.split(" from ")
          letter, cords = front.split(" is ")
          dx, dy = cords.split(",").map(&:to_i)
          @locations[letter] = [:from, l, dx, dy]
        else
          letter, other = line.split(" is between ")
          la, lb = other.split(" and ")
          @locations[letter] = [:between, la, lb]
        end
      end
    end
  end
end
