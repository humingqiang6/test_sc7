# Ruby script to iterate through array using blocks

# Create an example array
my_array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Iterating through array using each block:"
my_array.each do |element|
  puts element
end

puts "\nUsing map to transform elements:"
transformed = my_array.map { |element| element.upcase }
puts transformed

puts "\nUsing select to filter elements:"
filtered = my_array.select { |element| element.length > 5 }
puts filtered