require_relative "./../../2026/day05/day05"
require_relative "./../spec_helper"

RSpec.describe Day05 do
  it "solves part 01 correctly" do
    expect(Day05.part01).to eq(20445)
  end

  it "solves part 02 correctly" do
    expect(Day05.part02).to eq(40091834)
  end
end