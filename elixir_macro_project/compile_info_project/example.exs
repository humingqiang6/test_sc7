# 使用宏的示例

# 引入宏定义
import CompileInfo

# 直接在脚本中使用宏
IO.puts("Using macro directly in script:")
print_and_save_compile_info()

# 在模块内部使用宏
defmodule TestModule do
  import CompileInfo

  def test_function do
    IO.puts("\nUsing macro inside a function:")
    print_and_save_compile_info()
    "Macro executed successfully"
  end
end

# 调用函数测试宏
result = TestModule.test_function()
IO.puts(result)