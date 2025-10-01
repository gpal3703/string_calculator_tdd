class StringCalculator
  def self.add(input)
    return 0 if input.strip.empty?

    numbers = parse_numbers(input)
    check_negatives(numbers)
    sum_valid_numbers(numbers)
  end

  private

  def self.parse_numbers(input)
    input = input.strip
    delimiter = /[\n,]/  # default

    if input.start_with?("//")
      delimiter_line, input = input.split("\n", 2)
      delimiter = extract_delimiter(delimiter_line)
    end

    input.split(delimiter).map(&:to_i)
  end

  def self.extract_delimiter(line)
    if line.include?("[")
      delimiters = line.scan(/\[(.+?)\]/).flatten
      Regexp.new(delimiters.map { |d| Regexp.escape(d) }.join("|"))
    else
      Regexp.new(Regexp.escape(line[2..-1]))
    end
  end

  def self.check_negatives(numbers)
    negatives = numbers.select { |n| n < 0 }
    unless negatives.empty?
      raise "Negative numbers not allowed: #{negatives.join(',')}"
    end
  end

  def self.sum_valid_numbers(numbers)
    numbers.reject { |n| n > 1000 }.sum
  end
end
