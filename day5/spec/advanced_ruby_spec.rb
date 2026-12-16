require_relative "../advanced_ruby"

RSpec.describe AdvancedRuby do
  describe ".apply_to_items" do
    it "transforms items using the given block" do
      result = described_class.apply_to_items([2, 4, 6]) { |number| number * 3 }
      expect(result).to eq([6, 12, 18])
    end

    it "returns a copy of the items when no block is given" do
      original = [1, 2, 3]
      result = described_class.apply_to_items(original)

      expect(result).to eq([1, 2, 3])
      expect(result).not_to equal(original)
    end
  end

  describe ".describe_event" do
    it "matches a created task event" do
      event = { type: :created, title: "Write RSpec tests" }
      expect(described_class.describe_event(event)).to eq("Created task: Write RSpec tests")
    end

    it "matches a completed task event with non-negative minutes" do
      event = { type: :completed, title: "Fix login bug", minutes: 45 }
      expect(described_class.describe_event(event)).to eq("Completed Fix login bug in 45 minutes")
    end

    it "matches a reassigned task event" do
      event = { type: :reassigned, title: "Update docs", assignee: "Rick" }
      expect(described_class.describe_event(event)).to eq("Reassigned Update docs to Rick")
    end

    it "returns unknown event when structure or guard does not match" do
      invalid_event = { type: :completed, title: "Bad data", minutes: -5 }
      expect(described_class.describe_event(invalid_event)).to eq("Unknown event")
    end
  end

  describe ".factorial" do
    it "returns 1 for 0 and 1" do
      expect(described_class.factorial(0)).to eq(1)
      expect(described_class.factorial(1)).to eq(1)
    end

    it "computes factorial recursively for positive integers" do
      expect(described_class.factorial(5)).to eq(120)
    end

    it "raises ArgumentError for negative numbers" do
      expect { described_class.factorial(-1) }.to raise_error(ArgumentError)
    end
  end

  describe ".sum_nested_numbers" do
    it "sums flat and deeply nested arrays" do
      nested = [1, [2, 3], [[4, 5], 6]]
      expect(described_class.sum_nested_numbers(nested)).to eq(21)
    end

    it "returns 0 for an empty array" do
      expect(described_class.sum_nested_numbers([])).to eq(0)
    end
  end
end
