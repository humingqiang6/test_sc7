#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .map block to transform and print:"
doubled = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element.upcase if element.is_a?(String)
  end
end
puts "Transformed array: #{doubled.compact}"

puts "\nUsing .select block to filter elements:"
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numbers only: #{numbers}"

puts "\nUsing .reject block to exclude elements:"
non_numbers = array.reject { |element| element.is_a?(Numeric) }
puts "Non-numbers: #{non_numbers}"

puts "\nUsing .each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end