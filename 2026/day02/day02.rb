class Day02
  def self.part01
    result = 0
    position = 0
    chars = ["r","o","y","g","b","v"]

    input = File.read("input.txt").split("")

    input.each_with_index do |current, index|
      distance = (chars.find_index(current)-position.to_i) % 6
      result += 6 if distance == 0
      result += distance

      position = chars.find_index(current)
    end
    result
  end

  def self.part02
    result = 0
    position = 0
    chars = ["r","o","y","g","b","v"]

    input = File.read("input.txt").strip.split("")

    counts = [0, 0, 0, 0, 0, 0]
    input.each do |current|
      counts[chars.find_index(current)] += 1
    end

    input.each do
      distance = 6
      while counts[(position + distance) % 6] == 0
        distance -= 1
      end

      target = (position + distance) % 6
      counts[target] -= 1
      result += distance
      position = target
    end

    result
  end
end

Day02.part01