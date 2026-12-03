class Day03
  def self.part01
    lines = File.readlines("input.txt", chomp: true)

    grid = []
    count = 0

    lines.each do |line|
      grid << line.chars
    end

    grid.each_with_index do |row,i|
      grid[i].each_with_index do |cell,j|
        if cell == "#"
          (1..grid.length).each do |k|
            if grid[i][j+k] == "#" &&
              grid.dig(i+k, j) == "#" &&
              grid.dig(i+k, j+k) == "#"
              count += 1
            end
          end
        end
      end
    end

    count
  end

  def self.part02
    42
  end
end

Day03.part01