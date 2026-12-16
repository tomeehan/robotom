class ToyRobotSimulator
  def initialize(input:, output:)
    @input = input
    @output = output
  end

  def run
    @input.each_line do |line|
      @output.puts "Hello world"
    end
  end
end
