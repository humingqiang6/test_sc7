/**
 * Функция для фильтрации списка строк
 * @param strings Список строк для фильтрации
 * @param minLength Минимальная длина строки для включения в результат
 * @return Отфильтрованный список строк
 */
fun filterStringsByMinLength(strings: List<String>, minLength: Int = 0): List<String> {
    return strings.filter { it.length >= minLength }
}

/**
 * Пример использования функции
 */
fun main() {
    val stringList = listOf("hello", "hi", "kotlin", "a", "programming", "")
    val filteredList = filterStringsByMinLength(stringList, 3)
    println("Исходный список: $stringList")
    println("Отфильтрованный список (мин. длина 3): $filteredList")
    
    // Дополнительный пример фильтрации - строки, содержащие определенную подстроку
    val filteredBySubstring = filterStringsBySubstring(stringList, "o")
    println("Фильтрация по подстроке 'o': $filteredBySubstring")
}

/**
 * Функция для фильтрации списка строк по содержанию подстроки
 * @param strings Список строк для фильтрации
 * @param substring Подстрока для поиска
 * @return Отфильтрованный список строк
 */
fun filterStringsBySubstring(strings: List<String>, substring: String): List<String> {
    return strings.filter { it.contains(substring, ignoreCase = true) }
}