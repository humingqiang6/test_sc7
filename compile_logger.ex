defmodule CompileLogger do
  @moduledoc """
  一个提供编译时日志记录功能的模块。
  """

  import Macro

  @doc """
  打印编译时信息并保存到随机命名的.ex文件中。

  ## 参数
    - message: 要记录的消息（可以是字符串或任意表达式）
    - opts: 可选参数
      - prefix: 日志前缀，默认为 "[CompileLog]"
      - dir: 保存目录，默认为当前目录

  ## 示例
      defmodule Example do
        use CompileLogger

        def example_function do
          log_compile_time("函数开始执行")
          # 你的代码...
          log_compile_time("函数执行完成", prefix: "[SUCCESS]")
        end
      end
  """
  defmacro log_compile_time(message, opts \\ []) do
    quote do
      unquote(log_compile_time_impl(message, opts))
    end
  end

  defp log_compile_time_impl(message, opts) do
    prefix = Keyword.get(opts, :prefix, "[CompileLog]")
    dir = Keyword.get(opts, :dir, ".")

    timestamp = Timex.now()
    
    random_filename = 
      :crypto.strong_rand_bytes(8)
      |> Base.url_encode64(padding: false)
      |> Kernel.<>(".ex")

    full_path = Path.join(dir, random_filename)

    # 构建要写入文件的内容
    log_content = """
    #{prefix} #{inspect(timestamp)}
    Message: #{inspect(message)}
    File: #{__CALLER__.file}
    Line: #{__CALLER__.line}
    Timestamp: #{Timex.format!(timestamp, "{ISO:Extended}")}
    ---

    """

    # 创建IO.puts调用用于控制台输出
    console_output = 
      quote do
        IO.puts(unquote("#{prefix} #{Timex.format!(unquote(timestamp), "{ISO:Extended}")}"))
        IO.puts(unquote("Message: #{inspect(message)}"))
        IO.puts(unquote("File: #{__CALLER__.file}, Line: #{__CALLER__.line}"))
        IO.puts("")
      end

    # 创建文件写入操作
    file_write = 
      quote do
        File.write!(
          unquote(full_path),
          unquote(log_content),
          [:append]
        )
      end

    # 返回组合的表达式
    quote do
      unquote(console_output)
      unquote(file_write)
      
      # 返回原始消息以便在链式调用中使用
      unquote(message)
    end
  end

  @doc """
  在编译时记录模块级别的信息。

  ## 示例
      defmodule MyModule do
        use CompileLogger
        
        log_module_info "正在加载模块 MyModule"
        
        def my_function do
          # ...
        end
      end
  """
  defmacro log_module_info(message) do
    quote do
      unquote(log_compile_time_impl(message, []))
    end
  end
end