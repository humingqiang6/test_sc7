# Exemplo de concorrência com processos em Elixir
defmodule ExemploConcorrencia do
  # Função que será executada em um processo separado
  def worker(nome, mensagem) do
    receive do
      {:start, sender} ->
        IO.puts("#{nome} recebeu: #{mensagem}")
        send(sender, {:done, nome})
      after
        5000 -> 
          IO.puts("#{nome} expirou esperando mensagem")
    end
  end

  # Função para calcular algo em paralelo
  def calcula_quadrado(numero) do
    Process.sleep(1000) # Simula um cálculo demorado
    numero * numero
  end

  # Função principal que demonstra concorrência
  def exemplo_concorrencia do
    IO.puts("=== Exemplo de Concorrência em Elixir ===")

    # Exemplo 1: Criando processos manualmente
    IO.puts("\n1. Criando processos manualmente:")
    
    pid1 = spawn(__MODULE__, :worker, ["Processo-1", "Olá do processo 1!"])
    pid2 = spawn(__MODULE__, :worker, ["Processo-2", "Olá do processo 2!"])
    
    send(pid1, {:start, self()})
    send(pid2, {:start, self()})
    
    # Aguardando respostas
    count = 0
    receive_messages(count, 2)
    
    # Exemplo 2: Usando Task para concorrência
    IO.puts("\n2. Usando Tasks para concorrência:")
    
    tasks = [
      Task.async(fn -> calcula_quadrado(2) end),
      Task.async(fn -> calcula_quadrado(3) end),
      Task.async(fn -> calcula_quadrado(4) end),
      Task.async(fn -> calcula_quadrado(5) end)
    ]
    
    resultados = Task.await_many(tasks)
    IO.puts("Resultados: #{inspect(resultados)}")
    
    # Exemplo 3: Enviando e recebendo mensagens entre processos
    IO.puts("\n3. Comunicação entre processos:")
    
    parent = self()
    
    spawn(fn ->
      Process.sleep(500)
      send(parent, {:resultado, "Dado calculado no processo filho"})
    end)
    
    receive do
      {:resultado, valor} ->
        IO.puts("Recebido do processo filho: #{valor}")
      after
        2000 ->
          IO.puts("Tempo esgotado esperando resposta do processo filho")
    end
    
    IO.puts("\nExemplo concluído!")
  end
  
  # Função auxiliar para receber mensagens
  defp receive_messages(count, total) when count < total do
    receive do
      {:done, nome} ->
        IO.puts("Recebido confirmação de #{nome}")
        receive_messages(count + 1, total)
      after
        1000 ->
          IO.puts("Timeout esperando por mensagens")
    end
  end
  
  defp receive_messages(count, total) when count >= total do
    IO.puts("Todas as mensagens recebidas (#{count}/#{total})")
  end
end

# Executando o exemplo
ExemploConcorrencia.exemplo_concorrencia()

# Demonstrando monitoramento de processos
IO.puts("\n4. Monitorando processos:")
spawn_monitor(fn -> 
  Process.sleep(1000)
  IO.puts("Processo monitorado terminando...")
  exit(:normal)
end)

receive do
  {:DOWN, _ref, :process, _object, reason} ->
    IO.puts("Processo filho terminou com razão: #{inspect(reason)}")
  after
    2000 ->
      IO.puts("Não recebido evento DOWN")
end