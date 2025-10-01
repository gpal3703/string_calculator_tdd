require_relative '../lib/string_calculator'

RSpec.describe StringCalculator do
  describe '.add' do
    it 'returns 0 for empty string' do
      expect(StringCalculator.add("")).to eq(0)
    end

    it 'returns the number itself for a single number' do
      expect(StringCalculator.add("5")).to eq(5)
    end

    it 'returns sum of two numbers' do
      expect(StringCalculator.add("1,2")).to eq(3)
    end

    it 'handles multiple comma-separated numbers' do
      expect(StringCalculator.add("1,2,3,4")).to eq(10)
    end

    it 'handles newlines as separators' do
      expect(StringCalculator.add("1\n2,3")).to eq(6)
    end

    it 'supports custom single-character delimiter' do
      expect(StringCalculator.add("//;\n1;2")).to eq(3)
    end

    it 'raises exception on negative number' do
      expect {
        StringCalculator.add("1,-2,3")
      }.to raise_error("Negative numbers not allowed: -2")
    end

    it 'shows all negative numbers in exception' do
      expect {
        StringCalculator.add("-1,-4,2")
      }.to raise_error("Negative numbers not allowed: -1,-4")
    end

    it 'ignores numbers greater than 1000' do
      expect(StringCalculator.add("2,1001")).to eq(2)
      expect(StringCalculator.add("1000,1")).to eq(1001)  # 1000 should be included
    end

    it 'supports delimiters of any length with brackets' do
      expect(StringCalculator.add("//[***]\n1***2***3")).to eq(6)
    end

    it 'supports multiple single-character delimiters' do
      expect(StringCalculator.add("//[*][%]\n1*2%3")).to eq(6)
    end

    it 'supports multiple long delimiters' do
      expect(StringCalculator.add("//[**][%%]\n1**2%%3")).to eq(6)
    end
  end
end
