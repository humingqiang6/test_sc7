# Ruby class with inheritance and method overriding

# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - child class provides its own implementation
  def speak
    "#{@name} barks loudly!"
  end

  # Inherited method that hasn't been overridden
  def move
    super  # Call parent's move method and potentially extend it
  end
end

# Another child class to demonstrate different method override
class Cat < Animal
  def initialize(name)
    super(name)
  end

  # Method overriding with different implementation
  def speak
    "#{@name} meows softly"
  end
end

# Example usage
puts "=== Animal Example ==="
generic_animal = Animal.new("Generic Animal")
puts generic_animal.speak

puts "\n=== Dog Example ==="
dog = Dog.new("Buddy", "Golden Retriever")
puts dog.speak      # This calls the overridden method in Dog class
puts dog.move       # This calls the inherited method from Animal class

puts "\n=== Cat Example ==="
cat = Cat.new("Whiskers")
puts cat.speak      # This calls the overridden method in Cat class
puts cat.move       # This calls the inherited method from Animal class