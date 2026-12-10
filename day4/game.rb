require_relative "board"
require_relative "player"

class Game
  def initialize(player_one, player_two)
    @board = Board.new
    @players = [player_one, player_two]
    @current_index = 0
  end

  def play
    puts "Tic Tac Toe"
    @board.display

    loop do
      player = current_player
      position = player.choose_move(@board)
      if position.nil?
        puts "\nGame ended."
        break
      end

      @board.place_mark(position, player.mark)
      @board.display

      if finished?
        announce_result
        break
      end

      switch_turn
    end
  end

  private

  def current_player
    @players[@current_index]
  end

  def switch_turn
    @current_index = (@current_index + 1) % @players.length
  end

  def finished?
    !@board.winner.nil? || @board.full?
  end

  def announce_result
    winning_mark = @board.winner
    if !winning_mark.nil?
      winner = @players.find { |player| player.mark == winning_mark }
      puts "#{winner.name} (#{winner.mark}) wins!"
    else
      puts "It is a draw!"
    end
  end
end
