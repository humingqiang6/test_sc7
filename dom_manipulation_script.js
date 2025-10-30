// Script para manipular o DOM e salvar em arquivo com nome aleatório

// Função para gerar nome aleatório
function generateRandomName() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.txt';
}

// Função para manipular o DOM (simulando a alteração de texto de um elemento)
function manipulateDOM() {
    // Verificando se estamos em ambiente de navegador
    if (typeof document !== 'undefined') {
        // Ambiente do navegador
        // Procurando um elemento existente ou criando um novo
        let element = document.getElementById('target-element');
        if (!element) {
            element = document.createElement('div');
            element.id = 'target-element';
            element.textContent = 'Texto original';
            
            // Adicionando ao body se não existir
            if (document.body) {
                document.body.appendChild(element);
            }
        }
        
        // Armazenando o texto antigo para comparação
        const oldText = element.textContent;
        
        // Alterando o texto do elemento
        element.textContent = 'Texto alterado via script DOM!';
        
        console.log('Texto do elemento alterado de: "' + oldText + '" para: "' + element.textContent + '"');
        
        return element.textContent;
    } else {
        // Ambiente Node.js - simulando manipulação
        console.log('Ambiente Node.js detectado - simulando manipulação do DOM');
        const oldText = 'Texto original';
        const newText = 'Texto alterado via script DOM!';
        console.log('Texto do elemento alterado de: "' + oldText + '" para: "' + newText + '"');
        return newText;
    }
}

// Função para salvar conteúdo em arquivo (funciona em Node.js ou com File API no navegador)
function saveToFile(content) {
    const randomFileName = generateRandomName();
    
    // Detectando ambiente (Node.js ou navegador)
    if (typeof window !== 'undefined' && window.navigator) {
        // Ambiente do navegador
        const blob = new Blob([content], { type: 'text/plain' });
        const url = URL.createObjectURL(blob);
        
        const a = document.createElement('a');
        a.href = url;
        a.download = randomFileName;
        
        document.body.appendChild(a);
        a.click();
        
        // Limpar
        setTimeout(() => {
            document.body.removeChild(a);
            window.URL.revokeObjectURL(url);
        }, 0);
        
        console.log('Arquivo baixado como: ' + randomFileName);
    } else {
        // Ambiente Node.js
        const fs = require('fs');
        fs.writeFileSync(randomFileName, content);
        console.log('Arquivo salvo como: ' + randomFileName);
    }
    
    return randomFileName;
}

// Função principal que executa todo o processo
function main() {
    console.log('Iniciando manipulação do DOM...');
    
    // Manipular o DOM
    const newText = manipulateDOM();
    
    // Salvar em arquivo com nome aleatório
    const fileName = saveToFile(newText);
    
    console.log('Processo concluído. Arquivo salvo como: ' + fileName);
}

// Executar o script
// Em ambiente navegador, isso executa quando o DOM estiver carregado
if (typeof document !== 'undefined') {
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', main);
    } else {
        main();
    }
} else {
    // Em ambiente Node.js, apenas executa
    main();
}

// Exportar funções para reutilização (se estiver em ambiente Node.js)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        generateRandomName,
        manipulateDOM,
        saveToFile,
        main
    };
}