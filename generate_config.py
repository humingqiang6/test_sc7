import random
import string
from datetime import datetime

# Definir as variáveis que serão usadas no template
config_items = {
    'database_host': 'localhost',
    'database_port': 5432,
    'max_connections': 100
}
server_name = 'myserver.local'
port = 8080
debug_mode = False

# Template de configuração
template_content = """# Arquivo de configuração gerado por Chef
{% for key, value in config_items.items() %}
{{ key }} = {{ value }}
{% endfor %}

# Configurações específicas do ambiente
server_name = {{ server_name }}
port = {{ port }}
debug_mode = {{ debug_mode }}
"""

# Função simples para simular substituição de template
def render_template(template, **kwargs):
    result = template
    for key, value in kwargs.items():
        result = result.replace('{{ ' + key + ' }}', str(value))
    # Processar o loop for simplesmente substituindo o bloco
    config_lines = []
    for key, value in kwargs.get('config_items', {}).items():
        config_lines.append(f"{key} = {value}")
    config_block = '\n'.join(config_lines)
    result = result.replace('{% for key, value in config_items.items() %}\n{{ key }} = {{ value }}\n{% endfor %}', config_block)
    return result

# Renderizar o template
rendered_config = render_template(template_content, 
                                 config_items=config_items,
                                 server_name=server_name,
                                 port=port,
                                 debug_mode=debug_mode)

# Gerar nome aleatório para o arquivo
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
random_filename = f"config_{random_suffix}.txt"

# Salvar o arquivo de configuração gerado
with open(f"/workspace/{random_filename}", "w") as f:
    f.write(rendered_config)

print(f"Arquivo de configuração gerado com nome: {random_filename}")