class Position
  DIRECTIONS = %w[NORTH EAST SOUTH WEST]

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
  end
end
