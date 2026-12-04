require_relative "./../../2026/day04/day04"
require_relative "./../spec_helper"

RSpec.describe Day04 do
  it "solves part1 correctly" do
    expect(Day04.part01).to eq(7909)
  end

  it "solves part2 correctly" do
    expect(Day04.part02).to eq(1989)
  end
end