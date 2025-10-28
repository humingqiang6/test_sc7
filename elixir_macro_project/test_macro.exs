defmodule CompileInfo do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }

    # 打印编译时信息
    IO.puts("Compile-time info:")
    IO.puts("- File: #{inspect(compile_info.file)}")
    IO.puts("- Module: #{inspect(compile_info.module)}")
    IO.puts("- Function: #{inspect(compile_info.function)}")
    IO.puts("- Line: #{inspect(compile_info.line)}")
    IO.puts("- Timestamp: #{inspect(compile_info.timestamp)}")

    # 生成随机文件名
    random_filename = "compile_info_#{:rand.uniform(1000000)}.ex"
    
    # 将信息保存到随机命名的.ex文件中
    file_content = """
    # Compile-time information saved at #{compile_info.timestamp}
    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      timestamp: #{inspect(compile_info.timestamp)}
    }
    """
    
    File.write(random_filename, file_content)
    IO.puts("Compile-time info saved to: #{random_filename}")

    # 返回一个简单的值，因为宏必须返回有效的AST
    quote do
      unquote(Macro.to_string(compile_info))
    end
  end
end

# 使用宏的示例
defmodule TestModule do
  import CompileInfo

  def test_function do
    print_and_save_compile_info()
    "Macro executed successfully"
  end
end

# 在模块定义之外使用宏
IO.puts("\nUsing macro outside module:")
require CompileInfo
CompileInfo.print_and_save_compile_info()

# 调用函数测试宏
IO.puts("\nUsing macro inside function:")
result = TestModule.test_function()
IO.puts(result)