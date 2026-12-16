class Table
  #  5x5 table:
  COLUMNS = 0..4
  ROWS = 0..4

  def include?(position)
    COLUMNS.include?(position.x) && ROWS.include?(position.y)
  end
end
