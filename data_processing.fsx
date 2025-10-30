open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [|1..12|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" fileName extension

// Função para processar dados usando pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)                    // Dobra cada valor
    |> List.filter (fun x -> x > 10)               // Filtra valores maiores que 10
    |> List.sort                                     // Ordena os valores
    |> List.rev                                      // Inverte a ordem

// Função para salvar dados em arquivo com nome aleatório
let saveDataToFile data =
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Environment.CurrentDirectory, fileName)
    
    let content = 
        data 
        |> List.map string 
        |> String.concat "\n"
    
    File.WriteAllText(filePath, content)
    printfn "Dados salvos no arquivo: %s" filePath
    filePath

// Exemplo de uso
let sampleData = [1; 5; 3; 8; 12; 15; 7; 20; 9; 11]

let processedData = 
    sampleData
    |> processData

let filePath = saveDataToFile processedData

printfn "Dados originais: %A" sampleData
printfn "Dados processados: %A" processedData