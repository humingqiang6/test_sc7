import random
import string
import os

# 定义Scala样例类的内容
scala_code_template = '''// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {{
  override def toString: String = s"Point($$x, $$y)"
}}

// 示例使用
val point = Point({x}, {y})
println(point)
'''

# 生成随机文件名
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"point_{random_string}.scala"

# 生成随机坐标点
x = round(random.uniform(-100, 100), 2)
y = round(random.uniform(-100, 100), 2)

# 用随机坐标替换模板中的值
scala_content = scala_code_template.format(x=x, y=y)

# 生成随机文件名
random_filename = generate_random_filename()

# 将内容写入随机命名的文件
with open(random_filename, 'w') as file:
    file.write(scala_content)

print(f"Scala样例类已保存到文件: {random_filename}")
print(f"坐标点: Point({x}, {y})")
print(f"文件内容:\n{scala_content}")