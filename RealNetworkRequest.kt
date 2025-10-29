import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// 创建HTTP客户端
val client = OkHttpClient()

// 使用协程发起网络请求
suspend fun fetchNetworkData(url: String): String = withContext(Dispatchers.IO) {
    val request = Request.Builder()
        .url(url)
        .build()
    
    client.newCall(request).execute().use { response ->
        if (!response.isSuccessful) throw IOException("Unexpected response code: ${response.code}")
        response.body?.string() ?: ""
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomFile(data: String) {
    val randomFileName = "Generated_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    
    val fileContent = """
        // Generated file: $randomFileName
        // Timestamp: ${System.currentTimeMillis()}
        
        object NetworkData {
            const val RESPONSE = ${data.replace("\n", "\\n").replace("\"", "\\\"")}
        }
        
        fun main() {
            println("Network response saved in: $randomFileName")
            println("Data: \${NetworkData.RESPONSE}")
        }
    """.trimIndent()
    
    file.writeText(fileContent)
    println("Data saved to: $randomFileName")
}

fun main() = runBlocking {
    println("发起网络请求到 httpbin.org...")
    
    try {
        // 使用httpbin.org进行测试请求
        val result = fetchNetworkData("https://httpbin.org/get?test=coroutines")
        println("网络请求成功，数据: $result")
        
        saveDataToRandomFile(result)
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        // 保存一个错误文件
        val randomFileName = "Error_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
        File(randomFileName).writeText("// Request failed: ${e.message}")
        println("错误信息已保存到: $randomFileName")
    }
}