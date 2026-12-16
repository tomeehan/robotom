class Robot
  attr_reader :position

  def initialize(table:)
    @table = table
  end

  def place(position)
    @position = position
  end
end
