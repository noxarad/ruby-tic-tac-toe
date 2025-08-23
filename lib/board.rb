class Board

  def initialize
    
    @board = [[" "," "," "],[" "," "," "],[" "," "," "]]
  end

  def solved?(piece)
    if @board[0].uniq.length == 1 and @board[0].uniq == piece
      return true
    elsif @board[1].uniq.length == 1 and @board[1].uniq == piece
      return true
    elsif @board[2].uniq.length == 1 and @board[2].uniq == piece
      return true
    elsif @board[0][0] == piece and @board[1][0] == piece and @board[2][0] == piece
      return true
    elsif @board[0][1] == piece and @board[1][1] == piece and@board[2][1] == piece
      return true
    elsif @board[0][2] == piece and @board[1][2] == piece and @board[2][2] == piece
      return true
    elsif @board[0][0] == piece and @board[1][1] == piece and @board[2][2] == piece
     return true
    elsif @board[0][2] == piece and @board[1][1] == piece and @board[2][0] == piece
      return true
    else
      false
    end
  end

  def render
    for row in 0..4
      case row
      when 0
        puts "#{@board[0][0]} | #{@board[0][1]} | #{@board[0][2]}"
      when 2
        puts "#{@board[1][0]} | #{@board[1][1]} | #{@board[1][2]}"
      when 4
        puts "#{@board[2][0]} | #{@board[2][1]} | #{@board[2][2]}"
      else
        puts "----------"
      end
    end
  end

  def change_board?(location, piece)
    location = location.split ""
    if location.length == 3 and ["a","b","c"].include? location[0] and ["1","2","3"].include? location[1]
      case location[0]
      when "a"
        row = 0
      when "b"
        row = 1
      when "c"
        row = 2
      end

      case location[1]
      when "1"
        column = 0
      when "2"
        column = 1
      when "3"
        column = 2
      end

      if @board[row][column] == " "
        @board[row][column] = piece
        true
      else
        false
      end
    else
      false
    end
  end
end
