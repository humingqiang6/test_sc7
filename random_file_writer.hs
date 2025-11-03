import System.IO
import System.CPUTime
import Control.Monad

-- Função para gerar um nome de arquivo baseado no tempo
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém o tempo atual em picosegundos
    cpuTime <- getCPUTime
    return $ "random_output_" ++ show (cpuTime `mod` 1000000) ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Lê todas as linhas de entrada do usuário
    content <- getContents
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName content
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName