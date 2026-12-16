class Robot
  attr_reader :position

  def initialize(table:)
    @table = table
  end

  def move
    place(position.move) if position
  end

  def left
    place(position.left) if position
  end

  def right
    place(position.right) if position
  end

  def place(position)
    @position = position if @table.include?(position)
  end
end
