class Player
  attr_reader :name, :mark

  def initialize(name, mark)
    @name = name
    @mark = mark
  end

  def choose_move(_board)
    raise NotImplementedError, "Subclasses must implement choose_move"
  end
end

class HumanPlayer < Player
  def choose_move(board)
    loop do
      print "#{@name} (#{@mark}), choose a position (1 to 9): "
      input = $stdin.gets
      return nil if input.nil?

      stripped = input.strip
      if !stripped.match?(/\A[1-9]\z/)
        puts "Enter a single number from 1 to 9."
        next
      end

      position = stripped.to_i
      if board.valid_move?(position)
        return position
      end

      puts "Position #{position} is already taken. Pick another one."
    end
  end
end

class ComputerPlayer < Player
  def choose_move(board)
    position = board.available_positions.sample
    puts "#{@name} (#{@mark}) picks position #{position}."
    position
  end
end
