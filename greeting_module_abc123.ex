defmodule GreetingModule do
  @doc """
  Функция приветствия, которая выводит сообщение на экран
  """
  def greet(name) do
    IO.puts("Привет, #{name}!")
  end

  @doc """
  Функция приветствия без параметров
  """
  def greet do
    IO.puts("Привет, мир!")
  end
end