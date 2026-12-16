require_relative "../../day4/board"

RSpec.describe Board do
  subject(:board) { described_class.new }

  describe "#valid_move? and #place_mark" do
    it "accepts an empty position from 1 to 9" do
      expect(board.valid_move?(5)).to be(true)
      expect(board.place_mark(5, "X")).to be(true)
      expect(board.valid_move?(5)).to be(false)
    end

    it "rejects out of range positions" do
      expect(board.valid_move?(0)).to be(false)
      expect(board.valid_move?(10)).to be(false)
      expect(board.place_mark(10, "X")).to be(false)
    end
  end

  describe "#winner" do
    it "detects a horizontal win" do
      [1, 2, 3].each { |position| board.place_mark(position, "X") }
      expect(board.winner).to eq("X")
    end

    it "detects a diagonal win" do
      [1, 5, 9].each { |position| board.place_mark(position, "O") }
      expect(board.winner).to eq("O")
    end

    it "returns nil when there is no winner yet" do
      board.place_mark(1, "X")
      board.place_mark(2, "O")
      expect(board.winner).to be_nil
    end
  end

  describe "#full?" do
    it "returns true when all nine cells are filled" do
      moves = %w[X O X X O O O X X]
      moves.each_with_index { |mark, index| board.place_mark(index + 1, mark) }

      expect(board.full?).to be(true)
      expect(board.winner).to be_nil
    end
  end
end
