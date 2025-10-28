#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with curly braces:"
array.each { |element| puts element }

puts "\nUsing map block to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing select block to filter elements:"
strings_only = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings_only}"