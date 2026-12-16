require_relative "position"
require_relative "robot"
require_relative "table"

class ToyRobotSimulator
  def initialize(input:, output:)
    @input = input
    @output = output
    @robot = Robot.new(table: Table.new)
  end

  def run
    @input.each_line do |line|
      command, arguements = line.split

      case command
      when "PLACE"
        place(arguements)
      when "REPORT"
        @output.puts(@robot.position) if @robot.position
      when "MOVE"
        @robot.move
      when "LEFT"
        @robot.left
      when "RIGHT"
        @robot.right
      else
        @output.puts "Unknown command"
      end
    end
  end

  private

  def place(arguements)
    return if arguements.nil?

    x, y, direction = arguements.split(",")
    position = Position.new(
      x: x.to_i,
      y: y.to_i,
      direction:
    )
    return if !Position::DIRECTIONS.include?(position.direction)
    @robot.place(position)
  end
end
