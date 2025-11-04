# Exemplo de macro em Crystal para gerar métodos
macro define_accessor_methods(property_name, property_type)
  def {{property_name.id}}
    @{{property_name.id}}
  end

  def {{property_name.id}}=(value : {{property_type}})
    @{{property_name.id}} = value
  end
end

# Usando o macro para gerar métodos getter e setter
class Pessoa
  @nome : String
  @idade : Int32

  define_accessor_methods(nome, String)
  define_accessor_methods(idade, Int32)

  def initialize(@nome, @idade)
  end
end

# Exemplo de uso
pessoa = Pessoa.new("João", 30)
puts pessoa.nome
puts pessoa.idade

pessoa.nome = "Maria"
pessoa.idade = 25

puts pessoa.nome
puts pessoa.idade