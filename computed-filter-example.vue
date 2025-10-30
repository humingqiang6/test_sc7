<template>
  <div>
    <h1>Exemplo de Propriedade Computada com Filtro</h1>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <button @click="saveToFile">Salvar Filtrados em Arquivo</button>
  </div>
</template>

<script>
export default {
  name: 'ComputedFilterExample',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã', category: 'Fruta', price: 2.50 },
        { id: 2, name: 'Carro', category: 'Veículo', price: 30000 },
        { id: 3, name: 'Banana', category: 'Fruta', price: 1.80 },
        { id: 4, name: 'Casa', category: 'Imóvel', price: 250000 },
        { id: 5, name: 'Laranja', category: 'Fruta', price: 2.00 },
        { id: 6, name: 'Moto', category: 'Veículo', price: 8000 },
      ]
    }
  },
  computed: {
    // Propriedade computada que filtra a lista de itens com base no termo de busca
    filteredItems() {
      if (!this.searchTerm) {
        return this.items;
      }
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase()) ||
        item.category.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }
  },
  methods: {
    // Método para salvar os itens filtrados em um arquivo com nome aleatório
    saveToFile() {
      const dataToSave = JSON.stringify(this.filteredItems, null, 2);
      
      // Gerar nome de arquivo aleatório
      const randomFileName = `filtered-items-${Math.floor(Math.random() * 1000000)}.json`;
      
      // Criar blob e link para download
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
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  padding: 8px;
  margin-bottom: 20px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 5px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 20px;
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #359c6d;
}
</style>