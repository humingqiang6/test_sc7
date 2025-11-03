class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.email});

  // Construtor nomeado alternativo
  Pessoa.nomeIdade(this.nome, this.idade) : email = null;

  // Construtor nomeado para criar uma pessoa com apenas nome
  Pessoa.apenasNome(this.nome) : idade = 0, email = null;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, email: $email)';
  }
}

void main() {
  // Exemplos de uso dos construtores nomeados
  var pessoa1 = Pessoa(nome: 'João', idade: 30, email: 'joao@email.com');
  var pessoa2 = Pessoa.nomeIdade('Maria', 25);
  var pessoa3 = Pessoa.apenasNome('Pedro');

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}