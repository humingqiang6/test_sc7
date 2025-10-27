import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// 示例：使用Kotlin协程和OkHttp发起网络请求并保存响应
class NetworkRequestWithOkHttp {
    private val client = OkHttpClient()
    
    // 使用协程发起网络请求
    suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
        try {
            val request = Request.Builder()
                .url(url)
                .build()
                
            println("发起网络请求到: $url")
            
            // 使用OkHttp发起同步请求（在IO调度器中执行以避免阻塞）
            val response = client.newCall(request).execute()
            val responseBody = response.body?.string()
            
            response.close() // 确保资源被释放
            
            responseBody ?: "响应体为空"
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
    val example = NetworkRequestWithOkHttp()
    
    // 使用协程发起网络请求
    val deferredResponse = async {
        example.fetchNetworkData("https://httpbin.org/get")
    }
    
    // 等待网络请求完成
    val response = deferredResponse.await()
    
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${System.currentTimeMillis()}_${(0..999999).random()}.json"
    
    // 保存响应到文件
    example.saveToFile(response, randomFileName)
    
    println("程序执行完成，响应已保存到: $randomFileName")
}
