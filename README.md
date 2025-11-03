# Exemplo de Uso de Array em VBA para Armazenar Dados de Planilha

Este projeto contém um exemplo de código VBA que demonstra como:

1. Usar um array para armazenar dados de uma planilha
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos

- `exemplo_array_vba.bas` - Código VBA com as funções necessárias
- Este arquivo README.md

## Funções Disponíveis

### `ExemploPreencherDadosTeste()`
- Preenche a planilha ativa com dados de exemplo para testar a funcionalidade

### `ArmazenarDadosEmArrayESalvar()`
- Lê todos os dados da planilha ativa
- Armazena esses dados em um array
- Gera um nome de arquivo aleatório baseado na data/hora atual
- Salva os dados em um arquivo de texto no diretório do workbook

## Como Usar

1. Abra o Excel e pressione `ALT + F11` para abrir o Editor do VBA
2. Crie um novo módulo (`Inserir > Módulo`)
3. Copie e cole o conteúdo do arquivo `exemplo_array_vba.bas` no módulo
4. Execute a sub-rotina `ExemploPreencherDadosTeste` para preencher dados de exemplo
5. Execute a sub-rotina `ArmazenarDadosEmArrayESalvar` para salvar os dados em um arquivo com nome aleatório

## Observações

- O nome do arquivo gerado seguirá o formato: `dados_yyyymmdd_hhmmss_numeroaleatorio.txt`
- Os dados são salvos no mesmo diretório do arquivo Excel
- O arquivo de saída usa tabulação como separador de colunas