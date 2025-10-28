# CompileInfo 宏

这个项目定义了一个名为 `print_and_save_compile_info` 的Elixir宏，用于：

1. 打印编译时信息
2. 将编译时信息保存到随机命名的 `.ex` 文件中

## 宏功能

`print_and_save_compile_info` 宏会收集以下编译时信息：

- 文件路径
- 模块名称
- 函数名称
- 行号
- 时间戳

## 使用方法

在您的模块中导入宏并使用：

```elixir
defmodule MyModule do
  import CompileInfo

  def my_function do
    print_and_save_compile_info()
  end
end
```

## 输出

宏会执行以下操作：

1. 在控制台打印编译时信息
2. 创建一个随机命名的 `.ex` 文件，包含编译时信息

## 示例

请参见 `example.exs` 文件了解如何使用宏的示例。

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed
by adding `compile_info_project` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:compile_info_project, "~> 0.1.0"}
  ]
end
```

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/compile_info_project>.

