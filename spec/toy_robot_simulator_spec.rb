require "stringio"
require_relative "../lib/toy_robot_simulator"

RSpec.describe ToyRobotSimulator do
  describe "#run" do
    context "when the command is not recognised" do
      it "prints 'Unknown command'" do
        input = StringIO.new("FAKE COMMAND")
        output = StringIO.new
        ToyRobotSimulator.new(input:, output:).run

        expect(output.string).to eq("Unknown command\n")
      end
    end

    it "PLACE's and REPORT's" do
      input = StringIO.new("PLACE 1,2,EAST\nREPORT\n")
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run

      expect(output.string).to eq("1,2,EAST\n")
    end

    it "ignores a PLACE with an invalid direction" do
      input = StringIO.new("PLACE 1,1,AN_INVALID_DIRECTION\nREPORT\n")
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run

      expect(output.string).to eq("")
    end

    it "MOVE's" do
      input = StringIO.new("PLACE 1,2,EAST\nMOVE\nREPORT\n")
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run

      expect(output.string).to eq("2,2,EAST\n")
    end

    it "turns LEFT and RIGHT" do
      pending "LEFT and RIGHT are not implemented yet"

      input = StringIO.new("PLACE 0,0,NORTH\nLEFT\nREPORT\n")
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run
      expect(output.string).to eq("0,0,WEST\n")

      input = StringIO.new("PLACE 0,0,NORTH\nRIGHT\nREPORT\n")
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run
      expect(output.string).to eq("0,0,EAST\n")
    end
  end
end
