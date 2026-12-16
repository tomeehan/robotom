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
  end
end
