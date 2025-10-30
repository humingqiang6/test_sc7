#!/usr/bin/env elixir

defmodule ConcurrencyExample do
  @doc """
  Creates multiple processes to perform concurrent tasks
  """
  def run do
    # Create a list of tasks to run concurrently
    tasks = 1..5 |> Enum.map(fn i ->
      Task.async(fn ->
        # Simulate some work with a random sleep time
        :timer.sleep(:rand.uniform(1000))
        result = expensive_calculation(i)
        {i, result}
      end)
    end)

    # Wait for all tasks to complete
    results = Task.await_many(tasks)

    # Generate a random filename
    random_filename = generate_random_filename()

    # Save results to the file
    content = "Concurrent Process Results:\n" <>
              Enum.map_join(results, "\n", fn {id, result} ->
                "Process #{id}: #{result}"
              end)

    File.write(random_filename, content)

    IO.puts("Results saved to #{random_filename}")
    IO.inspect(results)
  end

  defp expensive_calculation(n) do
    # Simulate an expensive calculation
    Enum.reduce(1..100_000, 0, fn i, acc -> acc + n * i end) |> div(1000)
  end

  defp generate_random_filename do
    # Generate a random string for the filename
    random_string = 
      12 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16()
      |> String.slice(0, 12)
      |> String.downcase()
    
    "concurrency_output_#{random_string}.txt"
  end
end

# Spawn multiple processes to demonstrate concurrency
defmodule ProcessExample do
  def run do
    # Create a counter process
    counter_pid = spawn_link(fn -> counter_loop(0) end)

    # Create several worker processes that will send messages to the counter
    workers = for i <- 1..5 do
      spawn(fn -> 
        # Do some work
        :timer.sleep(:rand.uniform(500))
        send(counter_pid, {:increment, self(), i})
        receive do
          {:count, value} -> 
            IO.puts("Worker #{i} received count: #{value}")
        after
          1000 -> 
            IO.puts("Worker #{i} timed out")
        end
      end)
    end

    # Wait for all workers to finish
    :timer.sleep(1000)
    
    # Get final count
    send(counter_pid, {:get_count, self()})
    receive do
      {:final_count, count} -> 
        IO.puts("Final count: #{count}")
    after
      1000 -> 
        IO.puts("Failed to get final count")
    end
    
    # Stop the counter process
    send(counter_pid, :stop)
  end

  defp counter_loop(count) do
    receive do
      {:increment, sender, value} ->
        new_count = count + value
        send(sender, {:count, new_count})
        counter_loop(new_count)
      {:get_count, sender} ->
        send(sender, {:final_count, count})
        counter_loop(count)
      :stop ->
        :stopped
    end
  end
end

# Demonstrate message passing between processes
defmodule MessagePassingExample do
  def run do
    parent = self()

    # Spawn a process that will send a message back
    spawn(fn ->
      :timer.sleep(500)
      send(parent, {:result, "Hello from spawned process!"})
    end)

    # Wait for the message
    receive do
      {:result, message} ->
        IO.puts("Received: #{message}")
        
        # Generate a random filename for this example
        random_filename = generate_random_filename()
        
        File.write(random_filename, "Message passing example result: #{message}")
        IO.puts("Result saved to #{random_filename}")
    after
      1000 ->
        IO.puts("Timeout waiting for message")
    end
  end

  defp generate_random_filename do
    # Generate a random string for the filename
    random_string = 
      8 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16()
      |> String.slice(0, 8)
      |> String.downcase()
    
    "message_passing_#{random_string}.txt"
  end
end

IO.puts("=== Running Concurrency Example ===")
ConcurrencyExample.run()

IO.puts("\n=== Running Process Example ===")
ProcessExample.run()

IO.puts("\n=== Running Message Passing Example ===")
MessagePassingExample.run()

IO.puts("\n=== All examples completed ===")