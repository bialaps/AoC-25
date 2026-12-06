class Day05
  def self.press(v,b)
    s = v.to_s

    case
    when b.include?("bksp")
      return s[0...-1].to_i
    when b.include?("oct") then v.to_s(8).to_i
    when b.include?("->") then
      num, sub = b.split("->")
      s.gsub(num,sub).to_i
    when b.include?("/") then v / b.split("/")[-1].to_i
    when b.include?("*") then v * b.split("*")[-1].to_i
    else
      (s << b).to_i
    end

  end

  def self.part01
    line = File.read("input.txt", chomp:true)

    s = Set[0]

    buttons = line.scan(/\[([^\]]+)\]/).flatten

    3.times do
      t = Set[0]
      s.each do |set|
        buttons.each do |button|
          t << press(set, button)
        end
      end
      s.merge(t)
    end

    s.sum
  end

  def self.part02
    line = File.read("input.txt", chomp:true)

    s = Set[0]

    buttons = line.scan(/\[([^\]]+)\]/).flatten

    loop do
      len = s.size
      t = Set[0]
      s.each do |set|
        buttons.each do |button|
          res = press(set, button)
          res = set if res > 9999
          t << res
        end
      end
      s.merge(t)

      break if s.size == len
    end

    s.sum
  end
end