open System
open System.IO
open System.Text

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName (extension: string) =
    let random = Random()
    let timestamp = DateTime.Now.ToString("yyyyMMddHHmmss")
    let randomNum = random.Next(1000, 9999)
    sprintf "processed_data_%s_%d%s" timestamp randomNum extension

// Função para processar dados usando pipeline
let processData (data: string list) =
    data
    |> List.map (fun (s: string) -> s.ToLower())  // Converter para minúsculas
    |> List.filter (fun (s: string) -> s.Length > 3)  // Filtrar strings com mais de 3 caracteres
    |> List.map (fun (s: string) -> sprintf "Processed: %s" s)  // Adicionar prefixo
    |> List.sort  // Ordenar alfabeticamente

// Função para salvar dados em arquivo com nome aleatório
let saveDataToFile data =
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Environment.CurrentDirectory, fileName)
    
    let content = String.concat Environment.NewLine data
    File.WriteAllText(filePath, content, Encoding.UTF8)
    
    printfn "Dados salvos no arquivo: %s" filePath
    filePath

// Dados de exemplo
let sampleData = [
    "Hello"
    "WORLD"
    "F#"
    "PIPELINE"
    "Example"
    "Data"
    "PROCESSING"
    "Function"
    "a"
    "UPPERCASE"
]

// Pipeline completo: processar dados e salvar no arquivo
let result = 
    sampleData
    |> processData
    |> saveDataToFile

printfn "Processamento concluído. Arquivo gerado: %s" result