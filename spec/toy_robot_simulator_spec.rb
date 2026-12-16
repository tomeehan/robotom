require "stringio"
require_relative "../lib/toy_robot_simulator"

RSpec.describe ToyRobotSimulator do
  describe "#run" do
    it "prints something" do
      input = StringIO.new
      output = StringIO.new
      ToyRobotSimulator.new(input:, output:).run

      expect(output.string).to eq("Hello world\n")
    end
  end
end
