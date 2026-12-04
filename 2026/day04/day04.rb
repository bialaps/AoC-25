class Day04
  def self.part01
    file = File.readlines("input.txt", chomp: true)
    input = file

    total = 0

    input.each do |line|
      chars = line.chars
      l = 1

      while true
        pattern = Array.new(l)
        ok = true
        slot = 0

        chars.each do |char|
          if char == "?"
          elsif pattern[slot].nil?
            pattern[slot] = char
          elsif pattern[slot] != char
            ok = false
          end

          slot += 1
          slot = 0 if slot == l
        end

        if ok
          total += l
          break
        end

        l += 1
      end
    end
    total
  end

  def self.part02
    input = [File.read("input.txt").delete("\n")]

    total = 0

    input.each do |line|
      chars = line.chars
      l = 1

    while true
      pattern = Array.new(l)
      ok = true
      slot = 0

      chars.each do |char|
        if char == "?"
        elsif pattern[slot].nil?
          pattern[slot] = char
        elsif pattern[slot] != char
          ok = false
        end

        slot += 1
        slot = 0 if slot == l
      end

      if ok
        total += l
        break
      end

      l += 1
    end
    end
    total
  end
end

Day04.part02