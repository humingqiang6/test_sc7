import configparser
import random
import string
import os

# Criar um objeto ConfigParser
config = configparser.ConfigParser()

# Adicionar seções e chaves de configuração
config['APP'] = {
    'nome': 'MeuAplicativo',
    'versao': '1.0.0',
    'descricao': 'Aplicativo de exemplo'
}

config['BANCO_DADOS'] = {
    'host': 'localhost',
    'porta': '5432',
    'nome': 'meubanco',
    'usuario': 'admin'
}

config['REDE'] = {
    'timeout': '30',
    'reconexao': 'true',
    'max_conexoes': '10'
}

config['LOG'] = {
    'nivel': 'INFO',
    'arquivo': 'app.log',
    'tamanho_maximo': '10MB'
}

# Gerar um nome de arquivo aleatório
nome_arquivo = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.ini'

# Salvar o arquivo INI
with open(nome_arquivo, 'w') as configfile:
    config.write(configfile)

print(f'Arquivo INI criado com sucesso: {nome_arquivo}')