#!/usr/bin/env ruby

# Create an example array
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using blocks:'

# Using .each block to print each element
fruits.each do |fruit|
  puts "Fruit: #{fruit}"
end

puts "\nUsing block with index:"
fruits.each_with_index do |fruit, index|
  puts "Index #{index}: #{fruit}"
end

puts "\nUsing map to transform elements:"
uppercase_fruits = fruits.map { |fruit| fruit.upcase }
puts uppercase_fruits

puts "\nUsing select to filter elements:"
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts long_name_fruits