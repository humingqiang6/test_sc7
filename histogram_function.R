# Função em R para gerar um histograma e salvar em um arquivo com nome aleatório
gerar_histograma_aleatorio <- function(dados = NULL, diretorio_saida = ".") {
  # Carregar biblioteca gráfica se necessário
  if (!require(graphics)) {
    stop("A biblioteca 'graphics' é necessária para criar o histograma.")
  }
  
  # Gerar dados aleatórios se não forem fornecidos
  if (is.null(dados)) {
    dados <- rnorm(1000)  # 1000 números aleatórios com distribuição normal
  }
  
  # Gerar nome aleatório para o arquivo
  nome_arquivo <- paste0("histograma_", 
                         format(Sys.time(), "%Y%m%d_%H%M%S"), 
                         "_", 
                         sample(10000:99999, 1), 
                         ".png")
  
  # Caminho completo do arquivo
  caminho_arquivo <- file.path(diretorio_saida, nome_arquivo)
  
  # Salvar o histograma em um arquivo PNG
  png(caminho_arquivo, width = 800, height = 600)
  hist(dados, 
       main = "Histograma", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  dev.off()
  
  # Retornar o nome do arquivo salvo
  cat("Histograma salvo como:", nome_arquivo, "\n")
  return(caminho_arquivo)
}

# Exemplo de uso:
# gerar_histograma_aleatorio()