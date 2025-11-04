import json
import random
import string

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра пользователя
user = User("Alice", 30)

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_filename}.json"

# Сохранение данных пользователя в JSON файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"User data saved to file: {filename}")