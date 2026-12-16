class ToyRobotSimulator
  COMMANDS = %w[]

  def initialize(input:, output:)
    @input = input
    @output = output
  end

  def run
    @input.each_line do |line|
      command = line.split.first

      if !COMMANDS.include?(command)
        @output.puts "Unknown command"
      end
    end
  end
end
