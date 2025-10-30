# Exemplos de Propriedade Computada com Filtro em Vue e JavaScript

Este repositório contém exemplos de como implementar uma propriedade computada para filtrar uma lista e salvar os resultados em um arquivo com nome aleatório.

## Arquivos

### 1. `computed-filter-example.vue`
Componente Vue que demonstra:
- Uma propriedade computada `filteredItems` que filtra uma lista com base em um termo de busca
- Um campo de entrada para o termo de filtro
- Um botão para salvar os itens filtrados em um arquivo com nome aleatório
- Exemplo de dados com diferentes categorias (frutas, veículos, imóveis)

### 2. `computed-filter-plain-js.js`
Exemplo em JavaScript puro que demonstra:
- Uma classe `ComputedFilter` que simula o comportamento de uma propriedade computada
- Cache para evitar cálculos desnecessários quando os dados não mudam
- Método para salvar os itens filtrados em um arquivo com nome aleatório
- Funcionamento tanto no ambiente Node.js quanto no navegador

## Como Funciona

### Propriedade Computada
- A propriedade computada `filteredItems` é recalculada automaticamente sempre que o termo de busca (`searchTerm`) é alterado
- Implementa cache para otimizar o desempenho
- Filtra os itens com base no nome ou categoria

### Salvamento em Arquivo
- Gera um nome de arquivo aleatório no formato `filtered-items-XXXXXX.json`
- Converte os dados filtrados para JSON com indentação
- No navegador: cria um link para download
- No Node.js: salva o arquivo no sistema de arquivos

## Execução

### Para o exemplo em JavaScript puro:
```bash
node computed-filter-plain-js.js
```

### Para o componente Vue:
O componente Vue pode ser usado em qualquer aplicação Vue 2 ou Vue 3. Ele inclui estilos básicos e funcionalidade completa para demonstração.