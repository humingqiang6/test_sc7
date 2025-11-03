from openpyxl import Workbook

# Criar um novo workbook
wb = Workbook()
ws = wb.active

# Adicionar dados de exemplo
dados = [
    ["Nome", "Idade", "Cidade", "Profissão"],
    ["João", 25, "São Paulo", "Engenheiro"],
    ["Maria", 30, "Rio de Janeiro", "Médica"],
    ["Pedro", 28, "Belo Horizonte", "Professor"],
    ["Ana", 35, "Salvador", "Advogada"],
    ["Carlos", 42, "Curitiba", "Arquiteto"],
    ["Fernanda", 29, "Porto Alegre", "Designer"]
]

# Preencher a planilha com os dados
for i, linha in enumerate(dados, start=1):
    for j, valor in enumerate(linha, start=1):
        ws.cell(row=i, column=j, value=valor)

# Salvar o arquivo
wb.save("/workspace/planilha_teste.xlsx")
print("Planilha de teste criada com sucesso: /workspace/planilha_teste.xlsx")