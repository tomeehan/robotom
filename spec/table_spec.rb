require_relative "../lib/table"
require_relative "../lib/position"

RSpec.describe Table do
  describe "#include?" do
    it "returns true when a Position's coordinates are valid" do
      position = Position.new(x: 1, y: 1, direction: "NORTH")
      expect(Table.new.include?(position)).to eq(true)
    end

    it "returns true when a Position's some coordinates are invalid" do
      position = Position.new(x: 999_999_999, y: 1, direction: "NORTH")
      expect(Table.new.include?(position)).to eq(false)
    end

    it "returns true when a Position's some coordinates are invalid" do
      position = Position.new(x: 999_999_999, y: 999_999_999, direction: "NORTH")
      expect(Table.new.include?(position)).to eq(false)
    end
  end
end
