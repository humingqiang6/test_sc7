// Scala function to sum a list of numbers
def sumNumbers(numbers: List[Int]): Int = {
  numbers.sum
}

// Alternative implementation using fold
def sumNumbersFold(numbers: List[Int]): Int = {
  numbers.foldLeft(0)(_ + _)
}

// Example usage
val numbers = List(1, 2, 3, 4, 5)
println(s"Sum of $numbers is ${sumNumbers(numbers)}")

val moreNumbers = List(10, 20, 30)
println(s"Sum of $moreNumbers is ${sumNumbersFold(moreNumbers)}")