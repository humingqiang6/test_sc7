import java.io.File
import java.net.URI
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.time.Duration
import java.util.*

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

// 发起网络请求并保存到随机命名的.kt文件
fun makeNetworkRequestAndSaveToFile() {
    val client = HttpClient.newHttpClient()
    val request = HttpRequest.newBuilder()
        .uri(URI("https://jsonplaceholder.typicode.com/todos/1"))
        .timeout(Duration.ofSeconds(10))
        .header("Accept", "application/json")
        .GET()
        .build()
    
    try {
        println("发起网络请求...")
        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        val responseBody = response.body()
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName("kt")
        println("随机生成的文件名: ${'$'}randomFileName")
        
        // 将网络请求结果保存到文件
        val file = File(randomFileName)
        file.writeText("""// 网络请求结果 - 保存于 ${'$'}{java.util.Date()}
val networkResponse = \"\"\"${'$'}responseBody\"\"\"

fun main() {
    println("从网络获取的数据:")
    println(networkResponse)
}
""")
        
        println("网络请求结果已保存到文件: ${'$'}randomFileName")
        println("文件内容预览:")
        println(file.readText())
        
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
        // 即使请求失败，也生成一个包含错误信息的文件
        val randomFileName = generateRandomFileName("kt")
        val file = File(randomFileName)
        file.writeText("""// 网络请求失败 - ${'$'}{java.util.Date()}
val errorMessage = \"\"\"${'$'}{e.message}\"\"\"

fun main() {
    println("网络请求失败:")
    println(errorMessage)
}
""")
        
        println("错误信息已保存到文件: ${'$'}randomFileName")
    }
}

fun main() {
    makeNetworkRequestAndSaveToFile()
}