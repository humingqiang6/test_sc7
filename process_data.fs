open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName () =
    let randomId = Guid.NewGuid().ToString().Substring(0, 8)
    sprintf "data_%s.txt" randomId

// Função para processar dados (exemplo: transformar strings)
let processData (data: string list) =
    data
    |> List.map (fun s -> s.Trim())           // Remove espaços em branco
    |> List.filter (fun s -> not (String.IsNullOrEmpty s))  // Remove vazios
    |> List.map (fun s -> s.ToUpper())        // Converte para maiúsculas
    |> List.sort                              // Ordena alfabeticamente

// Função para salvar dados em arquivo
let saveToFile (filePath: string) (data: string list) =
    let content = String.concat "\n" data
    File.WriteAllText(filePath, content)
    filePath

// Função principal com pipeline completo
let processAndSaveData (data: string list) =
    data
    |> processData
    |> fun processedData ->
        let fileName = generateRandomFileName ()
        processedData, fileName
    ||> saveToFile

// Exemplo de uso
[<EntryPoint>]
let main argv =
    let sampleData = [
        "  hello  "
        "world"
        "  "
        "fsharp"
        "pipeline"
        ""
        "example"
    ]
    
    printfn "Processando dados..."
    let savedFilePath = processAndSaveData sampleData
    printfn "Dados salvos em: %s" savedFilePath
    printfn "Conteúdo do arquivo:"
    printfn "%s" (File.ReadAllText savedFilePath)
    
    0
