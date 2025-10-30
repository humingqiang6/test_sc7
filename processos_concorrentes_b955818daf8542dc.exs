# Demonstração de processos concorrentes em Elixir

# Função para simular trabalho em um processo
defmodule Worker do
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("#{name} - Trabalho #{i}")
      :timer.sleep(1000) # Espera 1 segundo
    end)
    IO.puts("#{name} terminou!")
  end
end

# Criando processos concorrentes
IO.puts("Iniciando demonstração de concorrência...")

# Iniciar múltiplos processos
processo1 = spawn(Worker, :work, ["Processo-1", 3])
processo2 = spawn(Worker, :work, ["Processo-2", 2])
processo3 = spawn(Worker, :work, ["Processo-3", 4])

# Aguardar um pouco para ver os processos em execução
:timer.sleep(8000)

IO.puts("Demonstração concluída.")

# Exemplo com envio e recepção de mensagens entre processos
IO.puts("\n--- Exemplo com mensagens entre processos ---")

# Função que recebe mensagens
defmodule Receiver do
  def listen do
    receive do
      {:msg, content} -> 
        IO.puts("Recebido: #{content}")
        listen() # Chamada recursiva para continuar ouvindo
      {:stop} -> 
        IO.puts("Parando de ouvir...")
    end
  end
end

# Iniciar um processo receptor
receiver_pid = spawn(Receiver, :listen, [])

# Enviar mensagens
send(receiver_pid, {:msg, "Olá do processo principal!"})
send(receiver_pid, {:msg, "Outra mensagem!"})
:timer.sleep(1000)
send(receiver_pid, {:stop})

# Exemplo usando Task para concorrência
IO.puts("\n--- Exemplo com Task ---")

tasks = [
  Task.async(fn -> 
    :timer.sleep(2000)
    "Resultado da Task 1"
  end),
  Task.async(fn -> 
    :timer.sleep(1000) 
    "Resultado da Task 2"
  end),
  Task.async(fn -> 
    :timer.sleep(3000)
    "Resultado da Task 3"
  end)
]

# Coletar resultados
results = Task.await_many(tasks)
IO.inspect(results, label: "Resultados das tasks")