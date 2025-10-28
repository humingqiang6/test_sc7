import kotlinx.coroutines.*
import java.io.File
import java.net.URI
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.time.Duration
import java.util.*

// 使用协程发起网络请求的函数
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    val client = HttpClient.newHttpClient()
    val request = HttpRequest.newBuilder()
        .uri(URI("https://jsonplaceholder.typicode.com/todos/1"))
        .timeout(Duration.ofSeconds(10))
        .GET()
        .build()
    
    try {
        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        response.body()
    } catch (e: Exception) {
        // 如果网络请求失败，返回模拟数据
        println("网络请求失败: ${'$'}{e.message}")
        """{
    "userId": 1,
    "id": 1,
    "title": "delectus aut autem",
    "completed": false
}"""
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "/workspace/${'$'}fileName.${'$'}extension"
}

// 主函数
fun main() = runBlocking {
    println("发起网络请求...")
    
    // 发起网络请求
    val result = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("随机生成的文件名: ${'$'}randomFileName")
    
    // 将结果保存到文件
    val file = File(randomFileName)
    file.writeText("""// 网络请求结果
val networkResponse = \"\"\"${'$'}result\"\"\"

fun main() {
    println("网络响应: ${'$'}networkResponse")
}
""")
    
    println("网络请求结果已保存到文件: ${'$'}randomFileName")
    println("文件内容:")
    println(file.readText())
}