require 'erb'
require 'securerandom'

# Definir as variáveis que serão usadas no template
config_items = {
  'database_host' => 'localhost',
  'database_port' => 5432,
  'max_connections' => 100
}
server_name = 'myserver.local'
port = 8080
debug_mode = false

# Ler o template
template_content = File.read('/workspace/config.erb')

# Criar um contexto para as variáveis do template
class TemplateContext
  attr_accessor :config_items, :server_name, :port, :debug_mode
end

context = TemplateContext.new
context.config_items = config_items
context.server_name = server_name
context.port = port
context.debug_mode = debug_mode

# Processar o template com ERB
erb_template = ERB.new(template_content)
rendered_config = erb_template.result(context.instance_eval { binding })

# Gerar nome aleatório para o arquivo
random_filename = "config_#{SecureRandom.hex(8)}.txt"

# Salvar o arquivo de configuração gerado
File.write("/workspace/#{random_filename}", rendered_config)

puts "Arquivo de configuração gerado com nome: #{random_filename}"