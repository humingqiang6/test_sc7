import kotlinx.coroutines.*

// 模拟网络请求函数
suspend fun simulateNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        
        // 模拟从网络获取的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "userId": ${(1000..9999).random()}
            },
            "headers": {
                "content-type": "application/json",
                "server": "mock-server"
            }
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveDataToRandomFile(data: String) {
    val randomFileName = "Generated_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = java.io.File(randomFileName)
    
    val fileContent = """
        // Generated file: $randomFileName
        // Created at: ${java.util.Date()}
        
        object NetworkResponse {
            const val DATA = "${data.replace("\"", "\\\"").replace("\n", "\\n")}"
        }
        
        fun main() {
            println("Network response saved in: $randomFileName")
            println("Response data: \${NetworkResponse.DATA}")
        }
    """.trimIndent()
    
    file.writeText(fileContent)
    println("数据已保存到: $randomFileName")
}

fun main() = runBlocking {
    println("开始协程网络请求...")
    
    try {
        val result = simulateNetworkRequest()
        println("网络请求成功!")
        println("获取的数据: $result")
        
        saveDataToRandomFile(result)
        
        // 验证文件是否创建成功
        println("\n当前目录的.kt文件:")
        val currentDir = java.io.File(".")
        val ktFiles = currentDir.listFiles { file -> file.name.endsWith(".kt") }
        ktFiles?.forEach { file ->
            if(file.name.startsWith("Generated_")) {
                println("- ${file.name} (${file.length()} bytes)")
            }
        }
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}