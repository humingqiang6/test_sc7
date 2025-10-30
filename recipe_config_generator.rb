# Receita Chef para gerar arquivo de configuração com nome aleatório
require 'securerandom'

# Gerar um nome aleatório para o arquivo de configuração
random_filename = "config_#{SecureRandom.hex(8)}.txt"

template "/tmp/#{random_filename}" do
  source 'config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    config_items: {
      'database_host' => 'localhost',
      'database_port' => 5432,
      'max_connections' => 100
    },
    server_name: 'myserver.local',
    port: 8080,
    debug_mode: false
  )
  action :create
end

puts "Arquivo de configuração gerado com o nome: #{random_filename}"