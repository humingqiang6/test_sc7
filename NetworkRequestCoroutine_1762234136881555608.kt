import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutine {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")
            
            val responseCode = connection.responseCode
            println("GET Request Response Code: $responseCode")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    /**
     * 使用协程发起POST请求
     */
    suspend fun makePostRequest(url: String, body: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "POST"
            connection.doOutput = true
            connection.setRequestProperty("Content-Type", "application/json")
            connection.setRequestProperty("User-Agent", "Kotlin-Coroutine-Client/1.0")
            
            connection.outputStream.use { outputStream ->
                outputStream.write(body.toByteArray())
            }
            
            val responseCode = connection.responseCode
            println("POST Request Response Code: $responseCode")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

/**
 * 主函数演示如何使用协程发起网络请求
 */
suspend fun main() {
    val networkClient = NetworkRequestWithCoroutine()
    
    println("发起网络请求示例...")
    
    // 使用async并发发起多个请求
    val deferredGet = async {
        println("开始GET请求...")
        networkClient.makeGetRequest("https://httpbin.org/get")
    }
    
    val deferredPost = async {
        println("开始POST请求...")
        networkClient.makePostRequest("https://httpbin.org/post", "{\"message\":\"Hello from Kotlin Coroutine!\"}")
    }
    
    // 等待所有请求完成
    val getResponse = deferredGet.await()
    val postResponse = deferredPost.await()
    
    println("\nGET响应:")
    println(getResponse)
    
    println("\nPOST响应:")
    println(postResponse)
    
    // 也可以顺序执行
    println("\n顺序执行示例:")
    val sequentialResponse = networkClient.makeGetRequest("https://api.github.com/users/octocat")
    println("GitHub API响应: $sequentialResponse")
}