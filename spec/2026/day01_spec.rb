require_relative "./../spec_helper"
require_relative "./../../2026/day01/day01"

RSpec.describe Day01 do
  it "returns the correct result for part 1" do
    expect(Day01.part01).to eq(147517440)
  end
  it "returns the correct result for part 2" do
    expect(Day01.part02).to eq(333520242)
  end
end