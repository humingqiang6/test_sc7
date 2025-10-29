/*
 * Kotlin协程网络请求示例
 * 此代码演示了如何使用Kotlin协程发起网络请求并保存响应到随机命名的.kt文件中
 */

import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    println("开始网络请求...")
    
    // 使用withContext切换到IO调度器进行网络操作
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1500)
        
        // 模拟从API获取的数据
        val simulatedResponse = """
            {
                "status": "success",
                "data": {
                    "id": ${kotlin.random.Random.nextInt(1000, 9999)},
                    "message": "Hello from Kotlin coroutine network request!",
                    "timestamp": "${System.currentTimeMillis()}",
                    "coroutineId": "coroutine-${kotlin.random.Random.nextInt(100, 999)}"
                },
                "metadata": {
                    "server": "mock-server",
                    "version": "1.0.0",
                    "processingTime": "${kotlin.random.Random.nextInt(100, 500)}ms"
                }
            }
        """.trimIndent()
        
        println("网络请求完成")
        simulatedResponse
    }
}

// 将网络响应数据保存到随机命名的.kt文件
fun saveResponseToRandomFile(response: String) {
    // 生成随机文件名
    val timestamp = System.currentTimeMillis()
    val randomSuffix = (1000..9999).random()
    val fileName = "NetworkResponse_${timestamp}_${randomSuffix}.kt"
    
    // 创建文件内容
    val fileContent = """// Auto-generated file: $fileName
// Generated at: ${java.util.Date()}
// Response from simulated network request

object NetworkResponseData {
    const val RESPONSE_JSON = \"\"\"${response.replace("\"", "\\\"").replace("\n", "\\n")}\"\"\"
    
    fun getResponse(): String {
        return RESPONSE_JSON
    }
    
    fun printResponse() {
        println("网络响应数据:")
        println(RESPONSE_JSON)
    }
}

fun main() {
    println("随机生成的网络响应文件: $fileName")
    println("文件大小: ${response.length} 字符")
    NetworkResponseData.printResponse()
}
"""
    
    // 写入文件
    val file = java.io.File(fileName)
    file.writeText(fileContent)
    
    println("网络响应已保存到文件: $fileName")
    println("文件大小: ${file.length()} 字节")
}

// 主函数
fun main() = runBlocking {
    println("Kotlin协程网络请求示例")
    println("========================")
    
    try {
        // 发起网络请求
        val response = performNetworkRequest()
        
        println("\n获取到响应数据:")
        println(response)
        
        // 保存响应到随机命名的.kt文件
        saveResponseToRandomFile(response)
        
        println("\n演示完成！")
        
        // 列出当前目录中生成的文件
        println("\n当前目录中生成的网络响应文件:")
        val currentDir = java.io.File(".")
        val generatedFiles = currentDir.listFiles { file -> 
            file.name.startsWith("NetworkResponse_") && file.name.endsWith(".kt") 
        }
        
        if (generatedFiles != null && generatedFiles.isNotEmpty()) {
            generatedFiles.forEach { file ->
                println("- ${file.name} (${file.length()} bytes)")
            }
        } else {
            println("未找到生成的文件")
        }
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}