// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    
    printfn "Original numbers: %A" numbers
    printfn "Sum: %d" sum
    printfn "Average: %.2f" average
    printfn "Max: %d" max
    printfn "Min: %d" min
    printfn "Squared values: %A" squared
    printfn "Even numbers: %A" evenNumbers
    
    (sum, average, max, min, squared, evenNumbers)

// Example usage
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
processNumbers numbers

// Additional processing: calculate factorial of each number
let factorial n = 
    if n < 0 then 0
    else [1..n] |> List.fold (*) 1

let factorials = List.map factorial (List.filter (fun x -> x <= 10) numbers)
printfn "Factorials (for numbers <= 10): %A" factorials