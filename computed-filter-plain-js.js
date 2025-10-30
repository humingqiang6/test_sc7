// Exemplo de propriedade computada em JavaScript puro para filtrar uma lista
// e salvar em um arquivo com nome aleatório

class ComputedFilter {
  constructor(items) {
    this.items = items;
    this._searchTerm = '';
    this._cachedFilteredItems = null;
    this._cacheValid = false;
  }

  // Getter para o termo de busca
  get searchTerm() {
    return this._searchTerm;
  }

  // Setter para o termo de busca que invalida o cache
  set searchTerm(value) {
    if (this._searchTerm !== value) {
      this._searchTerm = value;
      this._cacheValid = false;
    }
  }

  // Propriedade computada: filtra a lista com base no termo de busca
  get filteredItems() {
    if (!this._cacheValid) {
      if (!this._searchTerm) {
        this._cachedFilteredItems = this.items;
      } else {
        this._cachedFilteredItems = this.items.filter(item =>
          item.name.toLowerCase().includes(this._searchTerm.toLowerCase()) ||
          item.category.toLowerCase().includes(this._searchTerm.toLowerCase())
        );
      }
      this._cacheValid = true;
    }
    return this._cachedFilteredItems;
  }

  // Método para salvar os itens filtrados em um arquivo com nome aleatório
  saveToFile() {
    const dataToSave = JSON.stringify(this.filteredItems, null, 2);
    
    // Gerar nome de arquivo aleatório
    const randomFileName = `filtered-items-${Math.floor(Math.random() * 1000000)}.json`;
    
    // Em ambiente Node.js, salvaria no sistema de arquivos
    // Em ambiente browser, criaria um link para download
    if (typeof window !== 'undefined') {
      // Ambiente browser
      const blob = new Blob([dataToSave], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = randomFileName;
      document.body.appendChild(a);
      a.click();
      
      // Limpar após o download
      setTimeout(() => {
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
      }, 0);
    } else {
      // Ambiente Node.js
      const fs = require('fs');
      fs.writeFileSync(randomFileName, dataToSave);
      console.log(`Arquivo salvo como: ${randomFileName}`);
    }
    
    return randomFileName;
  }
}

// Exemplo de uso
const items = [
  { id: 1, name: 'Maçã', category: 'Fruta', price: 2.50 },
  { id: 2, name: 'Carro', category: 'Veículo', price: 30000 },
  { id: 3, name: 'Banana', category: 'Fruta', price: 1.80 },
  { id: 4, name: 'Casa', category: 'Imóvel', price: 250000 },
  { id: 5, name: 'Laranja', category: 'Fruta', price: 2.00 },
  { id: 6, name: 'Moto', category: 'Veículo', price: 8000 },
];

const computedFilter = new ComputedFilter(items);

// Usando a propriedade computada
console.log('Todos os itens:', computedFilter.filteredItems);

computedFilter.searchTerm = 'fruta';
console.log('Itens filtrados por "fruta":', computedFilter.filteredItems);

computedFilter.searchTerm = 'veículo';
console.log('Itens filtrados por "veículo":', computedFilter.filteredItems);

// Salvar em arquivo com nome aleatório
const fileName = computedFilter.saveToFile();
console.log(`Dados salvos no arquivo: ${fileName}`);