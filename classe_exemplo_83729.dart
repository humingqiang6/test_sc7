class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.email});

  // Construtor nomeado
  Pessoa.adulto(this.nome, {this.email}) : idade = 18;

  // Outro construtor nomeado
  Pessoa.anonimo({this.email}) : nome = "Anônimo", idade = 0;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, email: $email)';
  }
}

void main() {
  // Exemplos de uso dos diferentes construtores
  var pessoa1 = Pessoa("João", 25, email: "joao@email.com");
  var pessoa2 = Pessoa.adulto("Maria", email: "maria@email.com");
  var pessoa3 = Pessoa.anonimo(email: "anonimo@email.com");

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}