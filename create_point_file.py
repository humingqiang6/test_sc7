import random
import string
import os
import time

# 生成随机文件名
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = str(int(time.time() * 1000))  # 使用毫秒时间戳
    return f"point_data_{timestamp}_{random_string}.txt"

# 创建一个表示坐标点的类（模拟Scala样例类）
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_scala_format(self):
        """返回类似Scala样例类的字符串表示"""
        return f"Point({self.x}, {self.y})"

# 创建坐标点实例
point = Point(3.5, 4.2)

# 生成随机文件名
random_filename = generate_random_filename()

# 将坐标点信息保存到随机命名的文件中
with open(random_filename, 'w') as file:
    file.write(point.to_scala_format())

print(f"坐标点信息已保存到文件: {random_filename}")
print(f"坐标点: {point}")

# 验证文件内容
with open(random_filename, 'r') as file:
    content = file.read()
    print(f"文件内容: {content}")