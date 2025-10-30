import json
import random
import string
import os


def save_user_data(user_data, base_filename="user_data"):
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        base_filename (str): Nome base para o arquivo (padrão: "user_data")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Verifica se user_data é um dicionário
    if not isinstance(user_data, dict):
        raise TypeError("user_data deve ser um dicionário")
    
    # Gera um nome de arquivo aleatório com base no nome base
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    filename = f"{base_filename}_{random_string}.json"
    
    # Caminho completo do arquivo
    filepath = os.path.join(os.getcwd(), filename)
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


# Exemplo de uso
if __name__ == "__main__":
    # Dados de exemplo do usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor",
        "habilidades": ["Python", "JavaScript", "SQL"]
    }
    
    # Salva os dados do usuário em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    print(f"Dados do usuário salvos em: {saved_file}")
    
    # Carrega e exibe os dados do usuário
    loaded_data = load_user_data(saved_file)
    print("Dados carregados:")
    print(json.dumps(loaded_data, indent=4, ensure_ascii=False))