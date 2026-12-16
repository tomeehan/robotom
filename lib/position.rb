class Position
  DIRECTIONS = %w[NORTH EAST SOUTH WEST].freeze

  attr_reader :x, :y, :direction

  def initialize(x:, y:, direction:)
    @x = x
    @y = y
    @direction = direction
  end

  def to_s
    "#{x},#{y},#{direction}"
  end

  def move
    case direction
    when "NORTH" then Position.new(x:, y: y + 1, direction:)
    when "EAST" then Position.new(x: x + 1, y:, direction:)
    when "SOUTH" then Position.new(x: x, y: y - 1, direction:)
    when "WEST" then Position.new(x: x - 1, y: y, direction:)
    end
  end
end
