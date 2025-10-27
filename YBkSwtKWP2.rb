#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using map block:"
doubled_elements = array.map { |element| element * 2 }
doubled_elements.each { |element| puts element }

puts "\nIterating with index using each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end