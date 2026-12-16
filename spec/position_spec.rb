require_relative "../lib/position"

RSpec.describe Position do
  describe "#to_s" do
    it "prints a given position with comma separators" do
      position = Position.new(x: 0, y: 0, direction: "NORTH")
      expect(position.to_s).to eq("0,0,NORTH")
    end
  end

  describe "#move" do
    it "moves NORTH" do
      position = Position.new(x: 0, y: 0, direction: "NORTH")

      expect(position.move.to_s).to eq("0,1,NORTH")
    end

    it "moves EAST" do
      position = Position.new(x: 0, y: 0, direction: "EAST")

      expect(position.move.to_s).to eq("1,0,EAST")
    end

    it "moves EAST" do
      position = Position.new(x: 0, y: 1, direction: "SOUTH")

      expect(position.move.to_s).to eq("0,0,SOUTH")
    end

    it "moves WEST" do
      position = Position.new(x: 1, y: 0, direction: "WEST")

      expect(position.move.to_s).to eq("0,0,WEST")
    end
  end

  describe "#left" do
    it "rotates anticlockise" do # e.g. NORTH to WEST
      position = Position.new(x: 0, y: 0, direction: "NORTH")

      expect(position.left.to_s).to eq("0,0,WEST")
    end
  end

  describe "#right" do
    it "rotates anticlockise" do # e.g. NORTH to EAST
      position = Position.new(x: 0, y: 0, direction: "NORTH")

      expect(position.right.to_s).to eq("0,0,EAST")
    end
  end
end
