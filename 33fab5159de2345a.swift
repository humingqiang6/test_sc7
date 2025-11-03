// Enum Swift com casos associados
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso?)
}

// Estrutura auxiliar para demonstrar caso associado
struct Progresso {
    let atual: Int
    let total: Int
    let descricao: String
}

// Exemplo de uso do enum
let resultado1 = Resultado.sucesso("Operação concluída com sucesso!")
let resultado2 = Resultado.falha("Erro de conexão")
let resultado3 = Resultado.carregando(Progresso(atual: 5, total: 10, descricao: "Processando dados..."))

// Demonstração de como usar switch com o enum
func exibirMensagem(_ resultado: Resultado<String>) {
    switch resultado {
    case .sucesso(let valor):
        print("✅ Sucesso: \(valor)")
    case .falha(let mensagem):
        print("❌ Falha: \(mensagem)")
    case .carregando(let progresso?):
        print("⏳ Carregando: \(progresso.descricao) (\(progresso.atual)/\(progresso.total))")
    case .carregando(nil):
        print("⏳ Estado de carregamento indefinido")
    }
}

// Testando a função
exibirMensagem(resultado1)
exibirMensagem(resultado2)