require_relative "../lib/robot"
require_relative "../lib/position"
require_relative "../lib/table"

RSpec.describe Robot do
  describe "#place" do
    it "sets a Position" do
      robot = Robot.new(table: Table.new)
      position = Position.new(x: 0, y: 0, direction: "NORTH")

      expect { robot.place(position) }
        .to change { robot.position }
        .from(nil)
        .to(position)
    end

    it "ignores postions with coordinates off the table" do
      robot = Robot.new(table: Table.new)

      robot.place(Position.new(x: 999_999_999, y: 999_999_999, direction: "NORTH"))

      expect(robot.position).to be_nil
    end

    it "stays where it is with coordinates off the table" do
      robot = Robot.new(table: Table.new)
      Position.new(x: 0, y: 0, direction: "NORTH")

      robot.place(Position.new(x: 999_999_999, y: 999_999_999, direction: "NORTH"))

      expect(robot.position).to be_nil
    end
  end

  describe "#move" do
    it "moves one square" do
      robot = Robot.new(table: Table.new)
      robot.place(Position.new(x: 0, y: 0, direction: "NORTH"))

      robot.move
      expect(robot.position.to_s).to eq("0,1,NORTH")
    end

    it "does not move if there is no position" do
      robot = Robot.new(table: Table.new)
      robot.move
      expect(robot.position).to be_nil
    end
  end

  describe "#left" do
    it "rotates left" do
      robot = Robot.new(table: Table.new)
      robot.place(Position.new(x: 0, y: 0, direction: "NORTH"))

      robot.left
      expect(robot.position.to_s).to eq("0,0,WEST")
    end
  end

  describe "#right" do
    it "rotates right" do
      robot = Robot.new(table: Table.new)
      robot.place(Position.new(x: 0, y: 0, direction: "NORTH"))

      robot.right
      expect(robot.position.to_s).to eq("0,0,EAST")
    end
  end
end
