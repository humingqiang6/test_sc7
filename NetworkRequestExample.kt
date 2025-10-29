import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 网络请求模拟函数
suspend fun fetchData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟返回的网络数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomId": "${UUID.randomUUID()}"
            }
        }
        """.trimIndent()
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
            const val RESPONSE = ${data.replace("\n", "").replace("\"", "\\\"")}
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
    println("发起网络请求...")
    
    try {
        val result = fetchData()
        println("网络请求成功，数据: $result")
        
        saveDataToRandomFile(result)
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}