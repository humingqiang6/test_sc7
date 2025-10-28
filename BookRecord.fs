// F#记录类型表示图书信息
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublishYear: int
    Genre: string
    Price: decimal
}

// 示例：创建一本图书实例
let sampleBook = {
    Id = 1
    Title = "F# Programming"
    Author = "Expert F# Author"
    ISBN = "978-1234567890"
    PublishYear = 2023
    Genre = "Programming"
    Price = 49.99m
}

// 打印图书信息的辅助函数
let printBook (book: Book) =
    printfn "ID: %d" book.Id
    printfn "Title: %s" book.Title
    printfn "Author: %s" book.Author
    printfn "ISBN: %s" book.ISBN
    printfn "Publish Year: %d" book.PublishYear
    printfn "Genre: %s" book.Genre
    printfn "Price: $%.2f" book.Price

// 示例使用
printBook sampleBook