import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 示例：使用Kotlin协程发起网络请求并保存响应
class NetworkRequestExample {
    // 模拟网络请求
    suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
        try {
            // 在实际应用中，这里会发起真正的网络请求
            // 为了演示目的，我们模拟返回一些数据
            println("发起网络请求到: $url")
            
            // 模拟网络延迟
            delay(1000)
            
            // 实际的网络请求代码 (需要添加网络库如OkHttp或Ktor)
            // val response = URL(url).readText()
            
            // 返回模拟数据
            """
            {
                "status": "success",
                "data": "网络请求结果示例",
                "timestamp": "${Date()}",
                "url": "$url"
            }
            """.trimIndent()
        } catch (e: Exception) {
            "错误: ${e.message}"
        }
    }
    
    // 保存数据到文件
    fun saveToFile(content: String, fileName: String) {
        val file = File(fileName)
        file.writeText(content)
        println("数据已保存到文件: ${file.absolutePath}")
    }
}

// 主函数
fun main() = runBlocking {
    val example = NetworkRequestExample()
    
    // 使用协程发起网络请求
    val deferredResponse = async {
        example.fetchNetworkData("https://jsonplaceholder.typicode.com/posts/1")
    }
    
    // 等待网络请求完成
    val response = deferredResponse.await()
    
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${System.currentTimeMillis()}.json"
    
    // 保存响应到文件
    example.saveToFile(response, randomFileName)
    
    println("程序执行完成，响应已保存到: $randomFileName")
}
