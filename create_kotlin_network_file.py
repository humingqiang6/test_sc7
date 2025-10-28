import random
import string
import os

def generate_random_filename(extension="kt"):
    """生成随机文件名"""
    letters_and_digits = string.ascii_lowercase + string.digits
    random_filename = ''.join(random.choice(letters_and_digits) for i in range(10))
    return f"{random_filename}.{extension}"

def create_kotlin_network_file():
    """创建包含协程网络请求示例的Kotlin文件"""
    random_filename = generate_random_filename("kt")
    
    kotlin_code = '''// 由协程网络请求生成的文件
import kotlinx.coroutines.*
import java.net.URI
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.time.Duration

// 使用协程发起网络请求的函数
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    val client = HttpClient.newHttpClient()
    val request = HttpRequest.newBuilder()
        .uri(URI("https://jsonplaceholder.typicode.com/todos/1"))
        .timeout(Duration.ofSeconds(10))
        .GET()
        .build()
    
    val response = client.send(request, HttpResponse.BodyHandlers.ofString())
    response.body()
}

fun main() = runBlocking {
    println("发起网络请求...")
    val result = fetchNetworkData()
    println("网络请求结果:")
    println(result)
}
'''
    
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(kotlin_code)
    
    print(f"随机生成的Kotlin文件: {random_filename}")
    print("文件内容:")
    print(kotlin_code)

if __name__ == "__main__":
    create_kotlin_network_file()