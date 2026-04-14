// F# программа для обработки списка чисел
// Сохраняет результаты в файл со случайным именем

open System
open System.IO

// Генерация случайного имени файла
let generateRandomFileName () =
    let random = new Random()
    let timestamp = DateTime.Now.ToString("yyyyMMdd_HHmmss")
    let randomPart = random.Next(10000, 99999)
    sprintf "output_%s_%d.txt" timestamp randomPart

// Функции обработки чисел
let square x = x * x
let isEven x = x % 2 = 0
let doubleValue x = x * 2

// Основная функция обработки
let processNumbers (numbers: int list) =
    let squared = List.map square numbers
    let evenOnly = List.filter isEven numbers
    let doubled = List.map doubleValue numbers
    let sum = List.sum numbers
    let average = if List.length numbers > 0 then float sum / float (List.length numbers) else 0.0
    
    (squared, evenOnly, doubled, sum, average)

// Главная функция программы
[<EntryPoint>]
let main argv =
    // Исходный список чисел
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Исходный список чисел: %A" numbers
    
    // Обработка чисел
    let squared, evenOnly, doubled, sum, average = processNumbers numbers
    
    // Формирование результата
    let result = 
        sprintf "=== Результаты обработки чисел ===\n" +
        sprintf "Исходные числа: %A\n" numbers +
        sprintf "Квадраты чисел: %A\n" squared +
        sprintf "Только четные: %A\n" evenOnly +
        sprintf "Удвоенные значения: %A\n" doubled +
        sprintf "Сумма: %d\n" sum +
        sprintf "Среднее значение: %.2f\n" average +
        sprintf "===================================\n"
    
    // Генерация случайного имени файла
    let fileName = generateRandomFileName ()
    let fullPath = Path.Combine(Directory.GetCurrentDirectory(), fileName)
    
    // Запись в файл
    File.WriteAllText(fullPath, result)
    
    printfn "\nРезультаты сохранены в файл: %s" fullPath
    printfn "\nСодержимое файла:"
    printfn "%s" result
    
    0
