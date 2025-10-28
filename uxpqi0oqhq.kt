// 由协程网络请求生成的文件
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
