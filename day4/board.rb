class Board
  WINNING_LINES = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
  ].freeze

  def initialize
    @cells = Array.new(9, " ")
  end

  def display
    puts ""
    @cells.each_slice(3).with_index do |row, row_index|
      rendered_row = row.each_with_index.map do |cell, col_index|
        position = (row_index * 3) + col_index + 1
        cell == " " ? position.to_s : cell
      end
      puts " #{rendered_row.join(' | ')}"
      puts "---+---+---" if row_index < 2
    end
    puts ""
  end

  def available_positions
    @cells.each_index.select { |index| @cells[index] == " " }.map { |index| index + 1 }
  end

  def valid_move?(position)
    index = position - 1
    index >= 0 && index < @cells.length && @cells[index] == " "
  end

  def place_mark(position, mark)
    return false if !valid_move?(position)

    @cells[position - 1] = mark
    true
  end

  def winner
    WINNING_LINES.each do |line|
      marks = line.map { |index| @cells[index] }
      first_mark = marks.first
      if first_mark != " " && marks.all? { |mark| mark == first_mark }
        return first_mark
      end
    end
    nil
  end

  def full?
    @cells.all? { |cell| cell != " " }
  end
end
