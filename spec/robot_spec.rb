require_relative "../lib/robot"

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
  end
end
