require_relative 'lib/board'
require_relative 'lib/modules'
require 'pry-byebug'


p "Input format is letterNumber (example: a1, b2, c3)"
active_board = Board.new
turn = 1

while turn <= 9
  if turn % 2 != 0
    input = ["X", "Crosses"]
  elsif
    turn % 2 == 0
    input = ["O", "Noughts"]
  end

  active_board.render
  p "Choose a place for a #{input[1]}"
  location = gets
  if active_board.change_board?(location, input[0])
    if active_board.solved?(input[0])
      active_board.render
      p "#{input[1]} win!"
      break
    end
    turn += 1
  else
    p "Wrong input buddy."
  end
  #Not sure why it goes up to 10, it just does
  if turn == 10
    active_board.render
    p "It's a draw :("
  end
end
