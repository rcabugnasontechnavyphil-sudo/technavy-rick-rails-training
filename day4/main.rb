require_relative "game"

def select_mode
  puts "Select game mode:"
  puts "1. Two players"
  puts "2. Play against computer"
  print "Choice (1 or 2): "
  input = $stdin.gets
  return "1" if input.nil?

  choice = input.strip
  return choice if choice == "1" || choice == "2"

  puts "Invalid choice, defaulting to two players."
  "1"
end

def read_player_name(default_name)
  print "Enter name for #{default_name} (leave blank for #{default_name}): "
  input = $stdin.gets
  return default_name if input.nil?

  name = input.strip
  name.empty? ? default_name : name
end

def start_game
  mode = select_mode
  first_name = read_player_name("Player 1")
  player_one = HumanPlayer.new(first_name, "X")

  if mode == "2"
    player_two = ComputerPlayer.new("Computer", "O")
  else
    second_name = read_player_name("Player 2")
    player_two = HumanPlayer.new(second_name, "O")
  end

  Game.new(player_one, player_two).play
end

start_game if __FILE__ == $PROGRAM_NAME
