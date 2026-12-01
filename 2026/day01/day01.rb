class Day01
  def self.part01
    lines = read_file
    ids = {}
    result = 0

    lines.each do |line|
      ids[line] = (ids[line] || 0) + 1
    end

    values = ids.sort_by {|k,v| -v }.first(3)

    values.each do |val|
      if result == 0
        result = val[0].to_i
      else
        result = result * val[0].to_i
      end
    end
    result
  end

  def self.part02
    lines = read_file
    ids = {}
    result = 0

    lines.each do |line|
      ids[line] = (ids[line] || 0) + 1
    end

    values = ids.sort_by {|k,v| -v }.last(3)

    values.each do |val|
      if result == 0
        result = val[0].to_i
      else
        result = result * val[0].to_i
      end
    end
    result
  end

  private

  def self.read_file
    File.readlines("input.txt", chomp:true)
  end
end

Day01.part01