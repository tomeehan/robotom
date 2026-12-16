require_relative "../lib/position"

RSpec.describe Position do
  describe "#to_s" do
    it "prints a given position with comma separators" do
      position = Position.new(x: 0, y: 0, direction: "NORTH")
      expect(position.to_s).to eq("0,0,NORTH")
    end
  end

  describe "#move" do
  end
end
